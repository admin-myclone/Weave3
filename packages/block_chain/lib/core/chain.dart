import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:block_chain/core/blob_ext.dart';
import 'package:block_chain/core/block_ext.dart';
import 'package:block_chain/core/sense_ext.dart';
import 'package:block_chain/fs/fs.dart';
import 'package:block_chain/indexer/indexer.dart';
import 'package:block_chain/utils/file_utils.dart';
import 'package:common/peher.dart';
import 'package:flutter/foundation.dart';
import 'package:mutex/mutex.dart';
import 'package:path/path.dart' as $path;
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave_annotations/weave_annotations.dart';
import 'package:weave_proto/google/protobuf/timestamp.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';
import 'package:weave_proto/weave/v1/block.pb.dart';

part 'chain.g.dart';

/// Exception thrown by the chain.
class ChainException implements Exception {
  /// The message of the exception.
  final String message;

  /// Creates a new chain exception.
  ChainException(this.message);

  @override
  String toString() => 'ChainException: $message';
}

/// The chain class.
@telemetry
class Chain {
  /// Singleton instance of the chain
  static Chain? _instance;

  /// Get the singleton instance of the chain
  static Chain get instance {
    if (_instance == null) {
      throw ChainException('Chain not initialized. Call Chain.init() first.');
    }
    return _instance!;
  }

  /// Initialize the singleton instance of the chain
  static Future<Chain> init(String path) async {
    // Check if the chain is already initialized
    if (_instance != null) {
      log.warning('Chain: Already initialized, returning existing instance');
      return _instance!;
    }

    log.info('Chain: Initializing singleton instance at $path');
    final chain = Chain(path);
    await chain.initialize();
    _instance = chain;
    return _instance!;
  }

  /// Disposes the singleton instance.
  static void disposeInstance() {
    if (_instance != null) {
      _instance!._dispose();
      _instance = null;
      log.info('Chain: Singleton instance disposed');
    }
  }

  /// The path to the chain directory.
  final String path;

  /// The directory of the chain.
  final Directory _blobsDir;
  final Directory _blocksDir;

  /// The blocks in the chain.
  final _blocks = SplayTreeMap<int, BlockExt>();
  final _blobs = HashMap<DateTime, BlobExt>();
  final _indexer = Indexer();

  /// The filesystem handler for this chain.
  final FS fs;

  /// The mutex for protecting the chain.
  final _mutex = ReadWriteMutex();

  /// The anchor of the chain.
  int? _anchor;

  /// Flag indicating if the chain has unsaved changes.
  bool _dirty = false;

  /// Added: Stream controller for block written events.
  final _blockWrittenController = StreamController<DateTime>.broadcast();

  /// Stream that emits the peher of a block when it is written to disk.
  Stream<DateTime> get blockWritten => _blockWrittenController.stream;

  /// Returns the blob at the given peher.
  BlobExt getBlob(DateTime peher) => _blob(peher);

  /// The head of the chain.
  BlockExt get head => _blocks.values.last;

  /// The number of blocks in the chain.
  int get numBlocks => _blocks.length;

  /// The number of days in the chain.
  SplayTreeMap<DateTime, List<BlockExt>> get days => _indexer.days;

  /// The indexer for this chain.
  Indexer get indexer => _indexer;

  /// Iterates through all blocks in chronological order.
  ///
  /// The callback is called for each block.
  /// This method uses firstKeyAfter to ensure blocks are processed in order.
  Future<void> forEachBlock(
    Future<void> Function(BlockExt block) callback,
  ) async {
    if (_blocks.isEmpty) return;

    var currentKey = _blocks.firstKey();
    while (currentKey != null) {
      final block = _blocks[currentKey]!;
      await callback(block);
      currentKey = _blocks.firstKeyAfter(currentKey);
    }
  }

  /// Creates a new chain.
  factory Chain(String path) {
    if (kDebugMode) {
      return Chain._telemetry(path);
    } else {
      return Chain._(path);
    }
  }

  /// Initializes the chain.
  Future<void> initialize() async {
    // Clear any existing data
    _blocks.clear();
    _blobs.clear();
    _indexer.clear();

    try {
      log.info('Chain: Initializing from $path');
      await _loadBlocks();

      // Write the genesis block if the chain is empty.
      if (numBlocks == 0) await _writeGenesisBlock();

      // Set the anchor to the last block's index
      if (_blocks.isNotEmpty) {
        _anchor = _blocks.values.last.index;
      }

      log.info('Chain: Initialization complete with $numBlocks blocks');
    } catch (e) {
      log.severe('Chain: Initialization failed: $e');
      throw ChainException('Initialization error: $e');
    }
  }

  /// Adds a list of senses to the chain.
  Future<void> addSenses(List<Sense> senses) async {
    if (senses.isEmpty) return;
    await _mutex.protectRead(() async {
      // Group senses by peher using SplayTreeMap
      final sensesByPeher = SplayTreeMap<DateTime, List<SenseExt>>();

      for (final sense in senses) {
        final ext = await fs.wrap(sense);
        log.fine('Chain: Wrapped sense ${sense.path} ${sense.hash}');

        // Check if the sense already exists.
        if (_containsSense(ext)) continue;

        // Add to the map, creating a new list if needed
        sensesByPeher.putIfAbsent(ext.peher, () => []).add(ext);
      }

      // Process each group of senses by peher
      for (final entry in sensesByPeher.entries) {
        _addSenses(entry.key, entry.value);
      }
    });

    await _writeBlocks();
  }

  /// Creates a new chain with telemetry.
  factory Chain._telemetry(String path) => ChainTelemetry(path);

  /// Private constructor
  Chain._(this.path)
      : _blobsDir = Directory($path.join(path, 'blobs')),
        _blocksDir = Directory($path.join(path, 'blocks')),
        fs = FS(Directory($path.join(path, 'data'))) {
    if (!_blobsDir.existsSync()) _blobsDir.createSync(recursive: true);
    if (!_blocksDir.existsSync()) _blocksDir.createSync(recursive: true);
  }

  /// Writes the blocks to the chain directory.
  Future<void> _writeBlocks() async {
    return await _mutex.protectWrite(() async {
      // Skip writing if the chain is not dirty
      if (!_dirty) {
        log.finer('Chain: No changes to write');
        return;
      }

      // Start from anchor and traverse through all blocks.
      var index = _anchor ?? _blocks.firstKey();
      log.info('Chain: Writing blocks from $index');
      while (index != null) {
        log.info('Chain: Writing block $_anchor');
        // Get the block
        final block = _blocks[index]!;

        // Write the block directly
        try {
          final path = _path(block.peher);
          log.info('Chain: Writing B:${block.index} (${block.numSenses})');

          // Get block data
          final blob = _blob(block.peher);
          final blobPath = '${_blobsDir.path}/$path.pb';
          final blockPath = '${_blocksDir.path}/$path.json';

          // Ensure parent directories exist
          final blobDir = Directory($path.dirname(blobPath));
          final blockDir = Directory($path.dirname(blockPath));
          if (!blobDir.existsSync()) blobDir.createSync(recursive: true);
          if (!blockDir.existsSync()) blockDir.createSync(recursive: true);

          // Write both files atomically
          await FileUtils.writeFileAtomic(blobPath, blob.toBuffer());
          await FileUtils.writeFileAtomic(
              blockPath, utf8.encode(block.stableJson));

          // Emit block written event for this block
          _blockWrittenController.add(block.peher);

          log.info('Chain: Block ${block.index} written successfully');
        } catch (e) {
          log.severe('Chain: Failed to write block ${block.index}: $e');
          throw ChainException('Failed to write block: $e');
        }

        // Move to the next block.
        index = _blocks.firstKeyAfter(index);
        if (index != null) _anchor = index;
      }

      // Clear the dirty flag
      _dirty = false;
    });
  }

  /// Checks if a sense is contained in the chain.
  bool _containsSense(SenseExt sense) {
    final path = sense.path;
    return _indexer.pathToBlockList(path)?.any((e) {
          return e.$2.any((i) => e.$1.senseAt(i).hash == sense.hash);
        }) ??
        false;
  }

  /// Writes the genesis block.
  Future<void> _writeGenesisBlock() async {
    log.info('Chain: Writing genesis block');

    // Create a genesis block.
    final sense = Sense(
      path: 'GENESIS',
      type: Sense_Type.TYPE_TEXT,
      data: Sense_Data(text: 'Let there be light.'),
      updatedAt: Timestamp.fromDateTime(
        DateTime.now().subtract(PeherExt.duration * PeherExt.perDay),
      ),
      origin: Sense_Origin.ORIGIN_SYSTEM,
    );

    // Add the sense to the chain.
    await addSenses([sense]);
  }

  void _addSenses(DateTime peher, List<SenseExt> senses) {
    // If the peher is before the anchor, we put it in the anchor.
    var blockIndex = 0;
    var prevHash = '0x0000000000000000000000000000000000000000';
    if (_anchor != null) {
      final anchorPeher = _blocks[_anchor!]!.peher;
      if (!peher.isAfter(anchorPeher)) {
        peher = anchorPeher;
        blockIndex = _anchor!;
        prevHash = _blocks[blockIndex]!.prevHash;
      } else {
        final lastKey = _blocks.lastKey()!;
        final lastBlock = _blocks[lastKey]!;
        assert(peher.isAfter(lastBlock.peher));
        blockIndex = lastBlock.index + 1;
        prevHash = lastBlock.hash;
      }
    }

    // Load the blob and insert the senses.
    final blob = _blob(peher)..insertSenses(senses);

    // Create a BlockExt using the fromBlob factory constructor
    final blockExt = BlockExt.fromBlob(
      blob: blob,
      index: blockIndex,
      prevHash: prevHash,
    );

    // Add the block to the chain
    _blocks[blockIndex] = blockExt;
    _indexer.addBlock(blockExt);

    // Mark the chain as dirty
    _dirty = true;
  }

  Future<void> _loadBlocks() async {
    // Load all block files, including those in subdirectories
    final blockFiles = <File>[];
    try {
      _listJSONFiles(_blocksDir, blockFiles);
      log.fine('Chain: Found ${blockFiles.length} block files');
    } catch (e) {
      throw ChainException('Failed to list block files: $e');
    }

    // Process each block file in parallel
    final futures = <Future<void>>[];
    for (final entry in blockFiles) {
      futures.add(() async {
        try {
          final content = await entry.readAsString();
          final json = jsonDecode(content);
          final blockProto = Block()..mergeFromProto3Json(json);
          final block = BlockExt(blockProto);

          // Each block has a unique peher key, so no locking needed
          _blocks[block.index] = block;
        } catch (e) {
          log.warning('Chain: Failed to load block ${entry.path}: $e');
          // Continue loading other blocks even if one fails
        }
      }());
    }

    // Wait for all loading operations to complete
    await Future.wait(futures);

    if (_blocks.isEmpty) {
      log.info('Chain: No valid blocks were loaded, creating empty chain');
      return;
    }

    try {
      // Verify blocks are in increasing order by index
      BlockExt? lastBlock;

      for (final block in _blocks.values) {
        // Verify block order and hash chain integrity
        if (lastBlock != null) {
          assert(block.peher.isAfter(lastBlock.peher),
              'Non-monotonic block order');
          assert(block.index > lastBlock.index, 'Non-monotonic indices');
          assert(block.prevHash == lastBlock.hash,
              'Hash chain broken: block ${block.index} prevHash != block ${lastBlock.index} hash');
        }

        _indexer.addBlock(block);

        log.fine('Chain: Loaded B:${block.index} (${block.numSenses} senses)');
        lastBlock = block;
      }
    } catch (e) {
      throw ChainException('Failed to process blocks: $e');
    }
  }

  /// Returns the blob for a block. Creates a new one only if the file doesn't exist.
  /// Throws if the file exists but is corrupt, since we must maintain consistency with block references.
  BlobExt _blob(DateTime peher) {
    // Check cache first - this is synchronous so no interleaving possible
    var blob = _blobs[peher];
    if (blob != null) return blob;

    final path = _path(peher);
    final file = File('${_blobsDir.path}/$path.pb');

    try {
      if (file.existsSync()) {
        final bytes = file.readAsBytesSync();
        try {
          blob = BlobExt(blob: Blob.fromBuffer(bytes));
          log.finer('Chain: Loaded blob $path (${bytes.length} bytes)');
        } catch (e) {
          final msg = 'Corrupt blob file $path: $e';
          log.severe('Chain: $msg');
          throw ChainException(msg);
        }
      } else {
        // Only create new blob if file doesn't exist
        blob = BlobExt(blob: Blob(peher: Timestamp.fromDateTime(peher)));
        log.fine('Chain: Created new blob $path');
      }

      // Cache the blob - this is synchronous so no interleaving possible
      _blobs[peher] = blob;
      return blob;
    } catch (e) {
      if (e is ChainException) rethrow;
      throw ChainException('Failed to read blob $path: $e');
    }
  }

  /// Returns the path of the block in format yyyyMM/millisecondsfromepoch.
  String _path(DateTime peher) {
    final utc = peher.toUtc();
    final year = utc.year.toString().padLeft(4, '0');
    final month = utc.month.toString().padLeft(2, '0');
    return '$year$month/${utc.millisecondsSinceEpoch}';
  }

  /// Recursively lists JSON files in a directory and its subdirectories.
  ///
  /// [dir] is the directory to search.
  /// [files] is the list to add files to.
  void _listJSONFiles(Directory dir, List<File> files) {
    for (final entity in dir.listSync()) {
      if (entity is File && entity.path.endsWith('.json')) {
        files.add(entity);
      } else if (entity is Directory) {
        _listJSONFiles(entity, files);
      }
    }
  }

  /// Disposes resources used by the chain.
  void _dispose() {
    _blockWrittenController.close();
  }
}
