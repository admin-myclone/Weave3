import 'dart:async';
import 'dart:io';

import 'package:common/file_utils.dart';
import 'package:common/mercator_tile.dart';
import 'package:path/path.dart' as p;
import 'package:tether_service/tether_service.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';
import 'package:weave_proto/tether/v1/service.pb.dart';

/// Disk-backed cache for reverse geocoded addresses using S2 cells at level 17.
class Reverse {
  static Reverse? _instance;
  static bool skipCache = false;
  final Map<int, Future<ReverseGeocodeResponse>> _pendingReverse = {};
  late final Directory _cacheDir;

  static Reverse get instance {
    assert(_instance != null, 'Addresser not initialized');
    return _instance!;
  }

  /// Initializes the singleton instance. Must be called before use.
  /// [path] is the directory path for storing S2 cell files.
  static void init({required String path}) {
    assert(_instance == null, 'Addresser.init called more than once');
    _instance = Reverse._(path);
  }

  Reverse._(String path) : _cacheDir = Directory(path) {
    if (!_cacheDir.existsSync()) _cacheDir.createSync(recursive: true);
  }

  /// Converts an Address proto to a readable string.
  static String format(Address address) {
    // Join non-empty fields in a logical order for human readability
    final parts = <String?>[
      address.number,
      address.street,
      address.hood,
      address.city,
      address.state,
      address.country,
      address.zip,
    ].where((part) => part != null && part.trim().isNotEmpty).toList();
    return parts.join(', ');
  }

  /// Returns the full file path for the address cache file associated with the given cell ID.
  String _addressFileName(int cellId) {
    return p.join(_cacheDir.path, '$cellId.address');
  }

  /// Returns the full file path for the geo features cache file associated with the given cell ID.
  String _geoFeaturesFileName(int cellId) {
    return p.join(_cacheDir.path, '$cellId.geo_features');
  }

  /// Fetches reverse geocode data from the server and caches both address and geo features.
  Future<ReverseGeocodeResponse> _reverse(LatLng latLng, int cellId) async {
    // Check for pending reverse geocode
    if (_pendingReverse.containsKey(cellId)) {
      return await _pendingReverse[cellId]!;
    }

    // Initiate reverse geocode and store future
    final fetchFuture = TetherService.instance.reverseGeocode(latLng: latLng);
    _pendingReverse[cellId] = fetchFuture;

    try {
      final response = await fetchFuture;
      assert(response.mercatorTileId == cellId, 'Tile ID mismatch in response');
      await FileUtils.writeFileAtomic(
        _addressFileName(cellId),
        response.address.writeToBuffer(),
      );
      await FileUtils.writeFileAtomic(
        _geoFeaturesFileName(cellId),
        response.geoFeatures.writeToBuffer(),
      );
      return response;
    } catch (e) {
      rethrow;
    } finally {
      unawaited(_pendingReverse.remove(cellId));
    }
  }

  /// Gets the address for the given [latLng].
  /// If cached, returns from disk. Otherwise, reverse geocodes and caches both address and geo features.
  Future<Address> getAddress(LatLng latLng) async {
    final cellId = MercatorTile.fromLatLng(latLng);
    final addressFile = File(_addressFileName(cellId));
    if (await addressFile.exists() && !Reverse.skipCache) {
      final address = Address()
        ..mergeFromBuffer(await addressFile.readAsBytes());
      return address;
    }

    // Not cached: fetch and store both
    return (await _reverse(latLng, cellId)).address;
  }

  /// Gets the geo features for the given [latLng].
  /// If cached, returns from disk. Otherwise, reverse geocodes and caches both address and geo features.
  Future<GeoFeatures> getGeoFeatures(LatLng latLng) async {
    final cellId = MercatorTile.fromLatLng(latLng);
    final geoFeaturesFile = File(_geoFeaturesFileName(cellId));
    if (await geoFeaturesFile.exists() && !Reverse.skipCache) {
      final features = GeoFeatures()
        ..mergeFromBuffer(await geoFeaturesFile.readAsBytes());
      return features;
    }

    // Not cached: fetch and store both
    return (await _reverse(latLng, cellId)).geoFeatures;
  }
}
