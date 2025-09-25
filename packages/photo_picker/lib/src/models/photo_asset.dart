import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:pretty_logger/pretty_logger.dart';

/// A wrapper around AssetEntity that provides additional functionality
class PhotoAsset {
  /// The underlying AssetEntity
  final AssetEntity entity;

  /// Create a PhotoAsset from an AssetEntity
  PhotoAsset(this.entity);

  /// The unique ID of the asset
  String get id => entity.id;

  /// The title of the asset
  String? get title => entity.title;

  /// The creation date of the asset
  DateTime get createDateTime => entity.createDateTime;

  /// The modification date of the asset
  DateTime get modifiedDateTime => entity.modifiedDateTime;

  /// The width of the asset in pixels
  int get width => entity.width;

  /// The height of the asset in pixels
  int get height => entity.height;

  /// The size of the asset in bytes
  int get size => entity.orientatedSize.longestSide.toInt();

  /// The duration of the asset if it's a video
  Duration get duration => Duration(seconds: entity.duration);

  /// The latitude of the asset if location data is available
  double? get latitude => entity.latitude;

  /// The longitude of the asset if location data is available
  double? get longitude => entity.longitude;

  /// Whether the asset is favorited
  bool get isFavorite => entity.isFavorite;

  /// Get a thumbnail for the asset
  Future<Uint8List?> getThumbnail({
    int size = 200,
    ThumbnailFormat format = ThumbnailFormat.jpeg,
    int quality = 100,
  }) async {
    try {
      return await entity.thumbnailDataWithSize(
        ThumbnailSize(size, size),
        quality: quality,
        format: format,
      );
    } catch (e) {
      log.severe('Error getting thumbnail for asset $id: $e');
      return null;
    }
  }

  /// Get the original file data for the asset
  Future<Uint8List?> getOriginalBytes() async {
    try {
      return await entity.originBytes;
    } catch (e) {
      log.severe('Error getting original bytes for asset $id: $e');
      return null;
    }
  }

  /// Get a widget that displays the asset
  Widget assetWidget({
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    return FutureBuilder<Uint8List?>(
      future: getThumbnail(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (snapshot.hasError || snapshot.data == null) {
          return const Center(child: Icon(Icons.error));
        }
        
        return Image.memory(
          snapshot.data!,
          fit: fit,
          width: width,
          height: height,
        );
      },
    );
  }
}
