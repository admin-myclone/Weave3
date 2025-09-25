import 'dart:async';
import 'dart:convert';
import 'dart:math' show min;
import 'dart:typed_data';

import 'package:common/mercator_tile.dart';
import 'package:image/image.dart' as img;
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/src/sensors/reverse.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';

/// Utility class for working with geo features and position data
class GeoFeaturesUtils {
  /// Fetch geo features for a list of Mercator tile IDs
  /// Returns a single GeoFeatures object with deduplicated features
  static Future<GeoFeatures> fetchForTileIds(List<int> tileIds) async {
    if (tileIds.isEmpty) {
      log.warning('Cannot fetch geo features: empty tile ID list');
      return GeoFeatures();
    }

    log.fine('Fetching geo features for ${tileIds.length} Mercator tiles');

    // Initialize Reverse geocoder
    final reverse = Reverse.instance;
    final result = <int, GeoFeatures>{};

    // Create a list of futures to fetch features for each cell in parallel
    final futures = <Future<void>>[];

    for (final tileId in tileIds) {
      // Create a future for each cell
      final future = () async {
        try {
          // Get center coordinates of the cell
          final tileCenter = MercatorTile.toLatLng(tileId);

          // Fetch geo features
          final features = await reverse.getGeoFeatures(tileCenter);
          result[tileId] = features;
          log.fine('Got ${features.features.length} features for tile $tileId');
        } catch (e) {
          log.warning('Error fetching features for tile $tileId: $e');
        }
      }();

      futures.add(future);
    }

    // Wait for all futures to complete
    await Future.wait(futures);

    // Deduplicate features
    return _dedupe(result);
  }

  /// Deduplicate features from a map of tile IDs to GeoFeatures
  /// Returns a single GeoFeatures object with deduplicated features
  static GeoFeatures _dedupe(Map<int, GeoFeatures> tileFeatures) {
    // Use a map to deduplicate features by ID
    final featuresMap = <String, GeoFeature>{};

    // Add all features to the map
    for (final features in tileFeatures.values) {
      for (final feature in features.features) {
        featuresMap[feature.id] = feature;
      }
    }

    // Create a new GeoFeatures object with the deduplicated features
    return GeoFeatures()..features.addAll(featuresMap.values);
  }

  /// Add geo features metadata to a PNG image
  /// Returns the PNG bytes with embedded metadata
  static Uint8List addMetadataToPng(img.Image image, GeoFeatures geoFeatures) {
    try {
      // Extract relevant data from geo features
      final featuresList = geoFeatures.features.asMap().entries.map((entry) {
        final index = entry.key;
        final feature = entry.value;

        // Only include essential properties to keep metadata small
        final featureData = <String, dynamic>{
          'name': feature.name,
          'types': feature.types.toList(),
          'index': index,
        };

        return featureData;
      }).toList();

      // Create metadata map with the simplified features
      final metadataMap = <String, dynamic>{
        'features': featuresList,
      };

      // Encode the image to PNG first
      final pngBytes = img.encodePng(image);
      log.fine('Base PNG encoded size: ${pngBytes.length} bytes');

      // Create the metadata JSON
      final metadataJson = jsonEncode(metadataMap);
      log.fine(
          'Adding metadata to PNG: ${metadataJson.substring(0, min(100, metadataJson.length))}...');
      log.fine('Features count: ${featuresList.length}');

      // Manually inject the text chunk into the PNG
      final pngWithMetadata =
          _injectTextChunk(pngBytes, 'weave3', metadataJson);
      log.fine('PNG with metadata size: ${pngWithMetadata.length} bytes');

      // Verify the modified bytes contain our text chunk
      final containsTextMarker = _containsTextChunk(pngWithMetadata);
      log.fine('Modified PNG contains tEXt marker: $containsTextMarker');

      return Uint8List.fromList(pngWithMetadata);
    } catch (e) {
      log.warning('Failed to add metadata to PNG: $e');
      return Uint8List.fromList(img.encodePng(image));
    }
  }

  /// Extract geo features metadata from a PNG image
  /// Returns a list of feature data containing name, types, and index
  static List<Map<String, dynamic>>? extractMetadataFromPng(
      Uint8List imageBytes) {
    try {
      log.fine('Extracting metadata from PNG');

      // Decode the PNG image
      final image = img.decodePng(imageBytes);
      if (image == null) {
        log.warning('Failed to decode PNG image');
        return null;
      }

      log.fine(
          'Successfully decoded PNG image: ${image.width}x${image.height}');

      // Try to get text data from the decoded image
      final textData = image.textData;
      log.fine('Text data available: ${textData != null}');

      // Debug the image object to see what's available
      log.fine(
          'Image properties: width=${image.width}, height=${image.height}');

      // Check if the image has any text chunks at all
      if (textData != null) {
        log.fine('Text chunks found: ${textData.keys.join(', ')}');
        log.fine('Text chunk count: ${textData.length}');
      } else {
        log.fine('No text chunks found in the decoded image');
      }

      if (textData == null || !textData.containsKey('weave3')) {
        log.warning('No weave3 metadata found in PNG text chunks');
        return null;
      }

      log.fine('Found weave3 metadata in PNG text chunks');
      final metadataJson = textData['weave3']!;
      log.fine(
          'Metadata JSON: ${metadataJson.substring(0, min(50, metadataJson.length))}...');

      try {
        final metadataMap = jsonDecode(metadataJson) as Map<String, dynamic>;
        if (!metadataMap.containsKey('features')) {
          log.warning('No features found in metadata JSON');
          return null;
        }

        final featuresList = metadataMap['features'] as List<dynamic>;
        log.fine(
            'Successfully extracted ${featuresList.length} features from metadata');
        return featuresList.cast<Map<String, dynamic>>();
      } catch (e) {
        log.warning('Failed to parse metadata JSON: $e');
        return null;
      }
    } catch (e) {
      log.warning('Error extracting metadata from PNG: $e');
      return null;
    }
  }

  /// Check if the PNG bytes contain a tEXt chunk
  static bool _containsTextChunk(List<int> bytes) {
    // Search for 'tEXt' signature in the bytes
    for (var i = 0; i < bytes.length - 4; i++) {
      if (bytes[i] == 116 && // 't'
          bytes[i + 1] == 69 && // 'E'
          bytes[i + 2] == 88 && // 'X'
          bytes[i + 3] == 116) {
        // 't'
        return true;
      }
    }
    return false;
  }

  /// Manually inject a text chunk into PNG bytes
  /// PNG format: 8-byte signature + series of chunks
  /// Each chunk: 4-byte length + 4-byte type + data + 4-byte CRC
  static List<int> _injectTextChunk(
      List<int> pngBytes, String keyword, String text) {
    // Convert the keyword and text to bytes
    final keywordBytes = utf8.encode(keyword);
    final textBytes = utf8.encode(text);

    // The chunk data is: keyword + null byte + text
    final chunkData = [...keywordBytes, 0, ...textBytes];

    // Calculate the chunk length (just the data length)
    final chunkLength = chunkData.length;

    // Create the length bytes (big-endian)
    final lengthBytes = [
      (chunkLength >> 24) & 0xFF,
      (chunkLength >> 16) & 0xFF,
      (chunkLength >> 8) & 0xFF,
      chunkLength & 0xFF
    ];

    // The chunk type is 'tEXt'
    final typeBytes = [116, 69, 88, 116]; // 'tEXt'

    // Calculate CRC32 of type + data
    final crcData = [...typeBytes, ...chunkData];
    final crc = _calculateCrc32(crcData);

    // Create the CRC bytes (big-endian)
    final crcBytes = [
      (crc >> 24) & 0xFF,
      (crc >> 16) & 0xFF,
      (crc >> 8) & 0xFF,
      crc & 0xFF
    ];

    // The complete chunk
    final chunk = [...lengthBytes, ...typeBytes, ...chunkData, ...crcBytes];

    // Insert the chunk after the IHDR chunk (which is after the 8-byte signature)
    // PNG signature is 8 bytes, then IHDR chunk which is typically 13 bytes of data + 12 bytes overhead
    // So we insert our chunk at position 33 (8 + 25)
    final result = List<int>.from(pngBytes);
    result.insertAll(33, chunk);

    return result;
  }

  /// Calculate CRC32 for PNG chunk
  static int _calculateCrc32(List<int> data) {
    // CRC32 polynomial used by PNG
    const polynomial = 0xEDB88320;

    // Initialize CRC
    var crc = 0xFFFFFFFF;

    // Update CRC for each byte
    for (final byte in data) {
      crc ^= byte;
      for (var i = 0; i < 8; i++) {
        if ((crc & 1) == 1) {
          crc = (crc >> 1) ^ polynomial;
        } else {
          crc = crc >> 1;
        }
      }
    }

    // Final XOR
    return crc ^ 0xFFFFFFFF;
  }
}
