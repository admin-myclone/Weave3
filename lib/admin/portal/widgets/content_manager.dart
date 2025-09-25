import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:block_chain/core/chain.dart';
import 'package:block_chain/core/sense_ext.dart';
import 'package:block_chain/fs/fs.dart';
import 'package:flutter/material.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/sensors.dart';
import 'package:weave3/admin/portal/widgets/health_data_viewer.dart';
import 'package:weave3/admin/portal/widgets/image_view.dart';
import 'package:weave3/admin/portal/widgets/positions_view/positions_view.dart';
import 'package:weave3/admin/portal/widgets/text_view.dart';
import 'package:weave_proto/tether/v1/health.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// A singleton manager for optimizing file content access
/// when the same file is used multiple times.
class ContentManager {
  static final ContentManager _instance = ContentManager._internal();

  /// Get the singleton instance
  static ContentManager get instance => _instance;

  /// Private constructor
  ContentManager._internal();

  /// Cache for image providers by file path
  final Map<String, ImageProvider> _imageCache = {};

  /// Cache for text content by file path
  final Map<String, String> _textCache = {};

  /// Cache for binary data by file path
  final Map<String, Uint8List> _binaryCache = {};

  /// Get content for a sense without unwrapping
  /// Returns appropriate widget based on sense type
  List<Widget> getDataWidgets(SenseExt senseExt,
      {bool disableOverlay = false}) {
    final sense = senseExt.naked;
    final fs = Chain.instance.fs;

    switch (sense.type) {
      case Sense_Type.TYPE_IMAGE:
        return [_getImageWidget(fs.dataPath(senseExt.path, FileExt.jpeg))];
      case Sense_Type.TYPE_TEXT:
        return [_getTextWidget(fs.dataPath(senseExt.path, FileExt.txt))];
      case Sense_Type.TYPE_AUDIO:
        return [_getTextWidget(fs.dataPath(senseExt.path, FileExt.mp3))];
      case Sense_Type.TYPE_POSITIONS:
        return [_getPositionsWidget(senseExt, disableOverlay: disableOverlay)];
      case Sense_Type.TYPE_HEALTH:
        return [_getHealthWidget(senseExt)];
      case Sense_Type.TYPE_UNSPECIFIED:
      default:
        return [_getGenericWidget(sense.type)];
    }
  }

  /// Get an image widget from a file path
  Widget _getImageWidget(String path) {
    final imageProvider = getImageProvider(path);
    return ImageView(imageProvider: imageProvider);
  }

  /// Get a text widget from a file path
  Widget _getTextWidget(String path) {
    return FutureBuilder<String>(
      future: getTextContent(path),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No content'));
        }

        return TextView(data: snapshot.data!);
      },
    );
  }

  /// Get a generic widget for unknown content types
  // Reverted to original simple implementation
  Widget _getGenericWidget(Sense_Type type) {
    return Center(
      child: Text(
        'Unsupported content type: $type',
        style: const TextStyle(fontFamily: 'monospace'),
      ),
    );
  }

  /// Get a widget to display health data
  Widget _getHealthWidget(SenseExt senseExt) {
    final fs = Chain.instance.fs;
    final pbPath = fs.dataPath(senseExt.path, FileExt.pb);

    // Load health data
    return FutureBuilder<String>(
      future: getTextContent(pbPath),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
              child: Text('Error loading health data: ${snapshot.error}'));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No health data found'));
        }

        try {
          // Parse the JSON into health data
          final healthData = HealthData();
          healthData.mergeFromProto3Json(jsonDecode(snapshot.data!));

          // Display health data
          return HealthDataViewer(
            healthData: healthData,
            struct: senseExt.naked.metadata,
          );
        } catch (e) {
          log.severe('Error processing health data: $e');
          return Center(child: Text('Error processing health data: $e'));
        }
      },
    );
  }

  /// Get a widget to display positions data with map and features
  Widget _getPositionsWidget(SenseExt senseExt, {bool disableOverlay = false}) {
    final fs = Chain.instance.fs;
    final pngPath = fs.dataPath(senseExt.path, FileExt.png);
    final jsonPath = fs.dataPath(senseExt.path, FileExt.json);

    // Load both PNG image and JSON position data
    return FutureBuilder<List<dynamic>>(
      future: Future.wait([
        getBinaryData(pngPath), // Load PNG image
        getTextContent(jsonPath) // Load JSON text
      ]),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
              child: Text('Error loading position data: ${snapshot.error}'));
        }

        if (!snapshot.hasData ||
            snapshot.data![0] == null ||
            snapshot.data![1] == null) {
          return const Center(child: Text('Missing position data files'));
        }

        // Extract image and position data
        final imageBytes = snapshot.data![0] as Uint8List;
        final jsonText = snapshot.data![1] as String;

        try {
          // Parse the JSON into position data
          final positions = Positions();
          positions.mergeFromProto3Json(jsonDecode(jsonText));

          if (imageBytes.isEmpty) {
            return const Center(child: Text('No position map image found'));
          }

          // Extract features from PNG metadata
          final features =
              GeoFeaturesUtils.extractMetadataFromPng(imageBytes) ??
                  <Map<String, dynamic>>[];

          // Create PositionsView with image, positions and features
          return PositionsView(
            image: MemoryImage(imageBytes),
            positions: positions,
            features: List<Map<String, dynamic>>.from(features),
            disableOverlay: disableOverlay,
          );
        } catch (e) {
          log.severe('Error processing position data: $e');
          return Center(child: Text('Error processing position data: $e'));
        }
      },
    );
  }

  /// Get an image provider for a file path, using cache if available
  ImageProvider getImageProvider(String path) {
    if (_imageCache.containsKey(path)) {
      return _imageCache[path]!;
    }
    log.fine('Cache miss for image data for $path');

    // Create a new file image provider
    final provider = FileImage(File(path));
    _imageCache[path] = provider;

    return provider;
  }

  /// Get text content for a file path, using cache if available
  Future<String> getTextContent(String path) async {
    if (_textCache.containsKey(path)) {
      return _textCache[path]!;
    }
    log.fine('Cache miss for text data for $path');

    try {
      final file = File(path);
      if (!await file.exists()) {
        log.warning('Text file not found: $path');
        return '';
      }

      final content = await file.readAsString();
      _textCache[path] = content;
      return content;
    } catch (e) {
      log.warning('Failed to read text file: $path, $e');
      return 'Error reading file: $e';
    }
  }

  /// Get binary data for a file path, using cache if available
  Future<Uint8List> getBinaryData(String path) async {
    if (_binaryCache.containsKey(path)) {
      return _binaryCache[path]!;
    }
    log.fine('Cache miss for binary data for $path');

    try {
      final file = File(path);
      if (!await file.exists()) {
        log.warning('Binary file not found: $path');
        return Uint8List(0);
      }

      final content = await file.readAsBytes();
      _binaryCache[path] = content;
      return content;
    } catch (e) {
      log.warning('Failed to read binary file: $path, $e');
      return Uint8List(0);
    }
  }

  /// Clear all caches
  void clearAllCaches() {
    _imageCache.clear();
    _textCache.clear();
    _binaryCache.clear();
  }

  /// Remove a specific file from all caches
  void removeFromCaches(String path) {
    _imageCache.remove(path);
    _textCache.remove(path);
    _binaryCache.remove(path);
  }
}
