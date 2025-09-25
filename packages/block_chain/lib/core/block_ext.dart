import 'package:block_chain/core/blob_ext.dart';
import 'package:common/stable.dart';
import 'package:fixnum/fixnum.dart';
import 'package:weave_proto/google/protobuf/timestamp.pb.dart';
import 'package:weave_proto/tether/v1/schema.pbenum.dart';
import 'package:weave_proto/weave/v1/block.pb.dart';

/// Extension methods for the [Block] class.
class BlockExt {
  final Block _block;

  /// Returns a stable JSON representation of the block.
  String get stableJson => Stable.json(_block);

  /// The peher of the block.
  DateTime get peher => _block.peher.toDateTime(toLocal: true);

  /// The index of the block.
  int get index => _block.index.toInt();

  /// The hash of the block.
  String get hash => _block.hash;

  /// The previous block's hash.
  String get prevHash => _block.prevHash;

  /// The formatted hash of the block.
  String get formattedHash => _formatHash(hash);

  /// The number of senses in the block.
  int get numSenses => _block.senseHashes.length;

  /// Returns a list of sense paths in the block with echo_status unspecified.
  List<String> get genesisPaths {
    return _block.senseHashes
        .where((senseHash) =>
            senseHash.echoStatus == Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED)
        .map((senseHash) => senseHash.sensePath)
        .toList();
  }

  /// The sense at the given index.
  Block_Hash senseAt(int index) => _block.senseHashes[index];

  /// Updates the block's index and prevHash, then returns a new BlockExt with refreshed hash.
  BlockExt withChainPosition({required int index, required String prevHash}) {
    final updatedBlock = Block()
      ..mergeFromMessage(_block)
      ..index = Int64(index)
      ..prevHash = prevHash;

    return BlockExt._refresh(updatedBlock);
  }

  /// Factory constructor that takes a Block directly.
  /// Decides whether to call the named constructor or the private constructor
  /// based on whether the block is already fully formed.
  factory BlockExt(Block block) {
    assert(block.hasHash(), 'Block hash must be set');
    assert(block.hasIndex(), 'Block index must be set');
    assert(block.prevHash.isNotEmpty, 'Block prevHash must be set');
    return BlockExt._(block);
  }

  /// Factory constructor that creates a block from a blob.
  factory BlockExt.fromBlob({
    required BlobExt blob,
    required int index,
    required String prevHash,
  }) {
    // Create a block with basic fields
    final block = Block(
      index: Int64(index),
      prevHash: prevHash,
      peher: Timestamp.fromDateTime(blob.peher),
      senseHashes: blob.senses
          .map((e) => Block_Hash(
                sensePath: e.path,
                hash: e.hash,
                echoStatus: e.echoStatus,
                type: e.type,
                origin: e.origin,
              ))
          .toList(),
    );

    return BlockExt._refresh(block);
  }

  /// Factory constructor that creates a BlockExt with a refreshed hash.
  /// This will clear the existing hash, generate stable JSON, and compute a new hash.
  factory BlockExt._refresh(Block block) {
    block.clearHash();
    block.hash = Stable.pbHash(block);

    // Create a BlockExt using the private constructor
    return BlockExt._(block);
  }

  /// Private constructor that doesn't call refresh.
  /// Asserts that index, prevHash, and hash are set.
  BlockExt._(Block block) : _block = block {
    assert(block.hasIndex(), 'Block index must be set');
    assert(block.prevHash.isNotEmpty, 'Block prevHash must be set');
    assert(block.hasHash(), 'Block hash must be set');
    // No need to calculate _stableJson as this is just a wrapper for what was on disk
  }

  /// Returns a string that displays a shortened version of the hash
  /// like "0xabcdef...123456"
  String _formatHash(
    String hash, {
    int prefixLength = 6,
    int suffixLength = 6,
  }) {
    final prefix = hash.substring(0, prefixLength);
    final suffix = hash.substring(hash.length - suffixLength);
    return '0x$prefix…$suffix';
  }

  @override
  String toString() =>
      'Block(index: ${_block.index}, peher: $peher, senses: $numSenses, hash: $formattedHash)';
}
