import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:common/common.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_picker/photo_picker.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/sensor.dart';
import 'package:sense/sensors.dart';
import 'package:weave_proto/google/protobuf/struct.pb.dart';
import 'package:weave_proto/google/protobuf/timestamp.pb.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart' as geo;
import 'package:weave_proto/tether/v1/schema.pb.dart';

class ImageSensor implements Sensor {
  /// Request permission to access photos.
  /// Returns true if permission is granted, false otherwise.
  static Future<bool> requestPermission() async {
    // Initialize PhotoManager
    await PhotoManager.setLog(true);
    final permission = await PhotoManager.requestPermissionExtend();
    log.info('Image sensor permissions: ${permission.isAuth}');
    return permission.isAuth;
  }

  static final _instance = ImageSensor();
  static ImageSensor get instance => _instance;

  /// Get the album containing all photos
  Future<AssetPathEntity?> _getAlbum({
    required DateTime start,
    required DateTime end,
  }) async {
    if (!await ImageSensor.requestPermission()) {
      return null;
    }

    final filterOption = FilterOptionGroup(
      createTimeCond: DateTimeCond(min: start, max: end),
    );

    final albums = await PhotoManager.getAssetPathList(
      onlyAll: true,
      type: RequestType.image,
      filterOption: filterOption,
    );
    return albums.isEmpty ? null : albums.first;
  }

  @override
  Future<List<Sense>> readings({
    required DateTime start,
    required DateTime end,
  }) async {
    final senses = <Sense>[];
    final album = await _getAlbum(start: start, end: end);
    if (album == null) return senses;
    var page = 0;
    const pageSize = 20;
    var finished = false;

    while (!finished) {
      final assets = await album.getAssetListPaged(page: page, size: pageSize);

      if (assets.isEmpty) {
        finished = true;
      } else {
        final senseFutures = assets.map((asset) => _convertAssetToSense(asset));
        final newSenses = await Future.wait(senseFutures);
        // Filter the newly fetched senses for the exclusive time range
        senses.addAll(newSenses.whereType<Sense>().where((s) =>
            s.updatedAt.toDateTime().isAfter(start) &&
            s.updatedAt.toDateTime().isBefore(end)));

        // Check if we have fetched all assets
        if (assets.length < pageSize) {
          finished = true;
        } else {
          page++;
        }
      }
    }

    // Sort by creation time, newest first
    senses.sort(
      (a, b) => b.updatedAt.toDateTime().compareTo(a.updatedAt.toDateTime()),
    );

    log.fine('ImageSensor: Found ${senses.length} images ($start - $end)');
    return senses;
  }

  Future<Sense?> _convertAssetToSense(AssetEntity asset) async {
    final dimensions = ImageUtils.computeScaledSize(asset.width, asset.height);
    final size = ThumbnailSize(dimensions.width, dimensions.height);
    final rawData = await asset.thumbnailDataWithOption(
      ThumbnailOption(
        size: size,
        quality: 95,
        format: ThumbnailFormat.jpeg,
      ),
    );

    if (rawData == null) {
      log.warning('Failed to get thumbnail data for asset ${asset.id}');
      return null;
    }
    final phash = await _computePerceptualHash(rawData);
    if (phash == null) {
      log.warning('Failed to compute perceptual hash for asset ${asset.id}');
      return null;
    }

    final kv = Struct()
      ..fields['mime-type'] = Value(stringValue: 'image/jpeg')
      ..fields['created-at'] = Value(
        stringValue: asset.createDateTime.toIso8601String(),
      );
    if (asset.latitude != 0) {
      kv.fields['lat'] = Value(numberValue: asset.latitude);
    }
    if (asset.longitude != 0) {
      kv.fields['lng'] = Value(numberValue: asset.longitude);
    }
    if (asset.isFavorite) {
      kv.fields['fav'] = Value(boolValue: asset.isFavorite);
    }
    if (asset.latitude != 0 && asset.longitude != 0) {
      final latLng = geo.LatLng()
        ..latitude = asset.latitude!
        ..longitude = asset.longitude!;
      final address = await Reverse.instance.getAddress(latLng);
      final geoFeatures = await Reverse.instance.getGeoFeatures(latLng);
      kv.fields['address'] = Value(stringValue: Reverse.format(address));

      // Filter features where the image's lat/lng is within the feature's bounding box
      final relevantFeatures = geoFeatures.features.where((feature) {
        if (!feature.hasBounds()) return false;

        // Create a LatLng point from the asset coordinates
        final point = geo.LatLng()
          ..latitude = asset.latitude!
          ..longitude = asset.longitude!;

        // Use the feature's bounds directly
        return point.latitude <= feature.bounds.northeast.latitude &&
            point.latitude >= feature.bounds.southwest.latitude &&
            point.longitude <= feature.bounds.northeast.longitude &&
            point.longitude >= feature.bounds.southwest.longitude;
      }).toList();

      // Convert relevant features to a string representation
      final featuresStr = relevantFeatures.map((f) => f.name).join(', ');
      kv.fields['nearby_features'] = Value(stringValue: featuresStr);
    }

    return Sense()
      ..path = 'i/$phash'
      ..type = Sense_Type.TYPE_IMAGE
      ..data = Sense_Data(image: rawData)
      ..metadata = kv
      ..updatedAt = Timestamp.fromDateTime(asset.createDateTime);
  }

  /// Computes a perceptual hash using a 13x13 grid and SHA-1.
  /// Returns a 40-character hex string that's both perceptual and cryptographically strong.
  Future<String?> _computePerceptualHash(Uint8List imageData) async {
    // Decode image
    final image = img.decodeImage(imageData);
    if (image == null) return null;

    // Resize to 13x13 and convert to grayscale
    final resized = img.copyResize(image, width: 13, height: 13);
    final gray = img.grayscale(resized);

    // Create binary representation based on mean
    num sum = 0;
    final pixels = List<num>.filled(169, 0);
    for (var y = 0; y < 13; y++) {
      for (var x = 0; x < 13; x++) {
        final pixel = gray.getPixel(x, y);
        final intensity = img.getLuminance(pixel);
        pixels[y * 13 + x] = intensity;
        sum += intensity;
      }
    }
    final mean = sum ~/ 169;

    // Create binary string (1 for above mean, 0 for below)
    final buffer = StringBuffer();
    for (var i = 0; i < 169; i++) {
      buffer.write(pixels[i] > mean ? '1' : '0');
    }

    // Compute SHA-1 of the binary pattern
    final digest = sha1.convert(utf8.encode(buffer.toString()));
    return digest.toString();
  }

  /// Captures an image using the device camera
  /// Returns a List of Sense objects with the captured image data
  @override
  Future<List<Sense>> capture() async {
    // Not implemented - using PhotoManager for selection only
    log.info('Camera capture not implemented');
    return [];
  }

  /// Selects an image from the device gallery using a native-like UI picker
  /// Returns a List of Sense objects with the selected image data
  ///
  /// [context] is required to show the native-like UI picker
  @override
  Future<List<Sense>> select(dynamic context) async {
    try {
      // Assert that context is a BuildContext
      assert(context is BuildContext,
          'Context must be a BuildContext for image selection');
      final buildContext = context as BuildContext;

      // Show the photo picker
      final selectedPhotoAssets = await PhotoPicker.show(
        buildContext,
        maxAssets: 10,
        title: 'Select Photos',
      );

      if (selectedPhotoAssets == null || selectedPhotoAssets.isEmpty) {
        log.info('Image selection cancelled or no images selected');
        return [];
      }

      log.info('Selected ${selectedPhotoAssets.length} images from gallery');

      // Convert assets to senses using our existing method
      final senseFutures = selectedPhotoAssets
          .map((photoAsset) => _convertAssetToSense(photoAsset.entity));
      final senses = await Future.wait(senseFutures);
      return senses.whereType<Sense>().toList();
    } catch (e, stackTrace) {
      log.severe('Error selecting images: $e');
      log.severe('Stack trace: $stackTrace');
      return [];
    }
  }
}
