import 'package:block_chain/core/chain.dart';
import 'package:block_chain/core/sense_ext.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';

/// Provider to fetch a Sense object by its path asynchronously.
final senseProvider =
    FutureProvider.family<SenseExt?, String>((ref, sensePath) async {
  final blocks = Chain.instance.indexer.pathToBlockList(sensePath);
  if (blocks == null) {
    log.warning('SenseProvider: Could not find sense for path: $sensePath');
    // Return null or throw an error, depending on desired handling
    return null;
  }
  final firstBlock = blocks.first;
  final senseIndex = firstBlock.$2.first;
  final blob = Chain.instance.getBlob(firstBlock.$1.peher);
  if (senseIndex < blob.senses.length) {
    // Return the SenseExt object instead of just the naked Sense
    return blob.senses[senseIndex];
  }
  return null;
});
