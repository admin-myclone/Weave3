import 'dart:collection';

import 'package:block_chain/core/block_ext.dart';
import 'package:common/peher.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// Maintains indices for efficient block lookups.
class Indexer {
  /// Maps days to blocks within that day, sorted by block index.
  final _days = SplayTreeMap<DateTime, List<BlockExt>>();

  /// Maps cumulative block index in genesis paths to a block.
  ///
  /// This data structure creates a continuous index for all genesis paths across all blocks.
  /// The key is not the block index, but rather the starting index of the first genesis path
  /// in that block within a global, continuous numbering system.
  ///
  /// For example:
  /// - If Block 0 has 3 genesis paths, it would be mapped at key 0
  /// - If Block 1 has 2 genesis paths, it would be mapped at key 3 (starting after Block 0's paths)
  /// - If Block 2 has 5 genesis paths, it would be mapped at key 5 (starting after Block 1's paths)
  ///
  /// This creates a continuous indexing system where:
  /// - Indices 0-2 refer to genesis paths in Block 0
  /// - Indices 3-4 refer to genesis paths in Block 1
  /// - Indices 5-9 refer to genesis paths in Block 2
  ///
  /// To find which block contains a specific genesis path index, use lastKeyBefore(index)
  /// to get the starting index of the block that contains that path.
  final _genesisPaths = SplayTreeMap<int, BlockExt>();

  /// Maps paths to a list of (BlockExt, senseIndices) tuples.
  final _pathToBlockList = HashMap<String, List<(BlockExt, List<int>)>>();

  /// Tracks paths with UNSPECIFIED echo status that need to be processed.
  /// Ordered by path string for consistent iteration.
  final _noEchoPaths = SplayTreeSet<String>();

  /// Tracks paths with FAILURE echo status that need attention.
  /// Ordered by path string for consistent iteration.
  final _errorEchoPaths = SplayTreeSet<String>();

  /// Tracks the last block containing a system-originated sense of a specific type.
  final _lastSystemSenseBlock = <Sense_Type, BlockExt>{};

  /// Returns all days in the chain.
  SplayTreeMap<DateTime, List<BlockExt>> get days => _days;

  /// Returns all genesis paths in the chain.
  /// The key is the cumulative count of blocks, and the value is the block.
  ///
  /// NOTE: This is an internal API. Use numGenesisPaths and genesisPathAtIndex instead.
  SplayTreeMap<int, BlockExt> get genesisPaths => _genesisPaths;

  /// Returns the total number of genesis paths across all blocks.
  ///
  /// This calculation is performed by finding the last block in the index
  /// and adding its starting position to the number of genesis paths it contains.
  int get numGenesisPaths {
    if (_genesisPaths.isEmpty) return 0;

    // Get the last entry in the index
    final lastKey = _genesisPaths.lastKey()!;
    final lastBlock = _genesisPaths[lastKey]!;

    // The total count is the starting position of the last block plus its path count
    final count = lastKey + lastBlock.genesisPaths.length;

    log.fine('Indexer: Total genesis paths: $count');
    return count;
  }

  /// Returns the genesis path at the given global index.
  ///
  /// @param index The global index of the genesis path
  /// @return The genesis path at the given index
  /// @throws AssertionError if the index is out of bounds
  String genesisPathAtIndex(int index) {
    assert(
        index >= 0 && index < numGenesisPaths, 'Index out of bounds: $index');

    // Find the block containing this index
    int blockIndex;
    if (_genesisPaths.containsKey(index)) {
      // Exact match - this is the start of a block
      blockIndex = index;
    } else {
      // Find the largest key less than index
      blockIndex = _genesisPaths.lastKeyBefore(index) ?? 0;
    }
    final block = _genesisPaths[blockIndex]!;

    // Calculate the relative index within this block
    final relativeIndex = index - blockIndex;

    // Log for debugging
    log.fine('Indexer: lookup index=$index, block=${block.index}');

    // Validate the relative index is within bounds
    if (relativeIndex < 0 || relativeIndex >= block.genesisPaths.length) {
      log.warning(
          'Invalid relative index: $relativeIndex for block with ${block.genesisPaths.length} paths');
      throw RangeError(
          'Genesis path index out of range: global=$index, relative=$relativeIndex, max=${block.genesisPaths.length - 1}');
    }

    // Return the genesis path
    return block.genesisPaths[relativeIndex];
  }

  /// Returns the last known block containing a system-originated sense of the given type.
  BlockExt? lastSystemSenseBlock(Sense_Type type) {
    return _lastSystemSenseBlock[type];
  }

  /// Returns all paths with UNSPECIFIED echo status, in sorted order.
  Set<String> get noEchoPaths => _noEchoPaths;

  /// Returns all paths with FAILURE echo status, in sorted order.
  Set<String> get errorEchoPaths => _errorEchoPaths;

  /// Returns all blocks and sense indices for a given path.
  List<(BlockExt, List<int>)>? pathToBlockList(String path) {
    return _pathToBlockList[path];
  }

  /// Adds a block to the day's list, maintaining ascending index order (lowest first).
  /// Automatically calculates the day's start timestamp from the block's peher.
  /// Also updates the path to block list mapping for all senses in the block.
  void addBlock(BlockExt block) {
    // Calculate day start timestamp from block's peher
    final dayStart = block.peher.dayStart;

    // Add to day index
    if (!_days.containsKey(dayStart)) {
      log.fine('Indexer: New day: $dayStart');
      _days[dayStart] = [block];
    } else {
      final day = _days[dayStart]!;

      // Empty list case
      if (day.isEmpty) {
        day.add(block);
        log.fine('Indexer: First block in day: ${block.index}');
      } else {
        // Get the last block index
        final lastIndex = day.length - 1;
        final lastBlockIndex = day[lastIndex].index;

        // Assert blocks are added in order
        assert(block.index >= lastBlockIndex,
            'Block order error: ${block.index} < $lastBlockIndex');

        // Duplicate check
        if (block.index == lastBlockIndex) {
          day[lastIndex] = block;
          log.fine('Indexer: Updated block: ${block.index}');
        } else {
          // Must be higher index, just append
          day.add(block);
          log.fine('Indexer: Appended block: ${block.index}');
        }
      }
    }
    // Process each sense in the block to update path mappings
    for (var i = 0; i < block.numSenses; i++) {
      final sense = block.senseAt(i);
      final sensePath = sense.sensePath;

      // Update the path to block list mapping for this sense
      final blockList =
          _pathToBlockList[sensePath] ?? <(BlockExt, List<int>)>[];

      final isNewPath = blockList.isEmpty;

      if (isNewPath) {
        // First block for this path
        blockList.add((block, [i]));
        // First block for this path
      } else {
        // Get the last block
        final lastBlock = blockList.last.$1;

        // Assert blocks are added in order
        assert(block.index >= lastBlock.index,
            'Block order error: ${block.index} < ${lastBlock.index}');

        if (block.index == lastBlock.index) {
          // Check if the block hash matches
          if (block.hash == lastBlock.hash) {
            // Same block (by hash), just add the sense index
            final indices = blockList.last.$2;
            indices.add(i);
            // Added sense index to existing block
          } else {
            // Different block with same index, update the existing entry
            blockList[blockList.length - 1] = (block, [i]);
            // Updated block with same index
          }
        } else {
          // Must be higher index, just append
          blockList.add((block, [i]));
          // Appended block to path
        }
      }

      _pathToBlockList[sensePath] = blockList;

      // Process the sense to update echo status tracking
      _processEchoStatus(sensePath, sense.echoStatus);

      // Track last block for system senses (only the original, pre-echo version)
      if (sense.origin == Sense_Origin.ORIGIN_SYSTEM &&
          sense.echoStatus == Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED) {
        _lastSystemSenseBlock[sense.type] = block;
        log.finest(
            'Indexer: Updated last system sense block for ${sense.type} to B:${block.index}');
      }
    }

    // Add block to genesis paths index
    _addBlockToGenesisPathsIndex(block);
  }

  /// Returns the block and sense index for a given path from the first block.
  /// Asserts that the sense has UNSPECIFIED echo status.
  /// @param path The sense path to look up
  /// @return Tuple of (BlockExt, int) containing the block and sense index
  (BlockExt, int) getRawSense(String path) {
    // Assert that the path exists in the map
    assert(_pathToBlockList.containsKey(path),
        'Path $path should exist in _pathToBlockList');

    final blockList = _pathToBlockList[path]!;

    // BlockList should never be empty if it exists in the map
    assert(
        blockList.isNotEmpty, 'BlockList for path $path should not be empty');

    // Get the first block and first sense index
    final firstBlock = blockList.first.$1;
    final firstSenseIndex = blockList.first.$2.first;

    // Get the sense
    final sense = firstBlock.senseAt(firstSenseIndex);

    // Assert that the echo status is UNSPECIFIED
    assert(sense.echoStatus == Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED,
        'Sense at $path should have UNSPECIFIED echo status, found: ${sense.echoStatus}');

    log.fine('Indexer: Retrieved raw sense for path: $path');
    return (firstBlock, firstSenseIndex);
  }

  /// Clears all indices.
  void clear() {
    _days.clear();
    _genesisPaths.clear();
    _pathToBlockList.clear();
    _noEchoPaths.clear();
    _errorEchoPaths.clear();
    _lastSystemSenseBlock.clear();
  }

  /// Process echo status and update the tracking sets.
  /// @param path The sense path
  /// @param echoStatus The echo status of the sense
  void _processEchoStatus(String path, Sense_EchoStatus echoStatus) {
    // Handle based on echo status
    switch (echoStatus) {
      case Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED:
        _noEchoPaths.add(path);
        log.fine('Indexer: Path needs echo: $path');
        break;
      case Sense_EchoStatus.ECHO_STATUS_SUCCESS:
        _noEchoPaths.remove(path);
        _errorEchoPaths.remove(path);
        break;
      case Sense_EchoStatus.ECHO_STATUS_FAILURE:
        _errorEchoPaths.add(path);
        _noEchoPaths.remove(path);
        log.fine('Indexer: Path echo failure: $path');
        break;
    }
  }

  /// Adds a block to the genesis paths index.
  ///
  /// The index is a continuous numbering system where each block's genesis paths
  /// are assigned sequential indices. This allows efficient lookup of any genesis
  /// path by its global index.
  ///
  /// @param block The block to add to the index
  void _addBlockToGenesisPathsIndex(BlockExt block) {
    // Skip if the block has no genesis paths
    if (block.genesisPaths.isEmpty) {
      log.info('Indexer: Skipping empty block ${block.index}');
      return;
    }

    // Calculate the index where this block's genesis paths should start
    var startIndex = 0;
    if (_genesisPaths.isNotEmpty) {
      final lastKey = _genesisPaths.lastKey()!;
      final lastBlock = _genesisPaths[lastKey]!;

      // Check if we're adding a block with a higher index
      if (block.index > lastBlock.index) {
        // Calculate the new start index by adding the number of paths in the last block
        startIndex = lastKey + lastBlock.genesisPaths.length;
        log.fine(
            'Indexer: Adding block ${block.index} at position $startIndex');
      } else if (block.index == lastBlock.index) {
        // If we're updating a block with the same index, use the same start position
        startIndex = lastKey;
        log.fine(
            'Indexer: Updating block ${block.index} at position $startIndex');
      } else {
        throw Exception(
            'Block index out of order: ${block.index} < ${lastBlock.index}');
      }
    } else {
      // First block in the index
      log.fine('Indexer: First block ${block.index} in index');
    }

    // Add the block to the index
    _genesisPaths[startIndex] = block;

    // Log the total count after adding
    log.fine('Indexer: Index updated, total paths: $numGenesisPaths');
  }
}
