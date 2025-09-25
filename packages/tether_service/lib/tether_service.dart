import 'dart:async';
import 'dart:io';

import 'package:auth_user/auth_user.dart';
import 'package:flutter/foundation.dart';
import 'package:grpc/grpc.dart';
import 'package:uuid/uuid.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';
import 'package:weave_proto/tether/v1/service.pbgrpc.dart';

/// Tether service for communicating with the backend
class TetherService {
  /// Helper to generate CallOptions with auth and correlation-id
  Future<CallOptions> _callOptions(String correlationId) async {
    final token = await AuthUser.instance.getUserIdToken();
    return CallOptions(metadata: {
      'authorization': 'Bearer $token',
      'correlation-id': correlationId,
    });
  }

  /// Singleton instance of the tether service
  static TetherService? _instance;

  /// Get the singleton instance of the tether service
  static TetherService get instance {
    assert(_instance != null,
        'TetherService not initialized. Call TetherService.init() first.');
    return _instance!;
  }

  /// Initialize the singleton instance of the tether service
  static Future<void> init({String? localCloneHost}) async {
    // Check if the service is already initialized
    assert(_instance == null, 'TetherService: Already initialized');
    final service = TetherService._();
    await service._initialize(localCloneHost: localCloneHost);

    _instance = service;
  }

  /// Disposes the singleton instance
  static void disposeInstance() {
    assert(_instance != null, 'TetherService: Not initialized');
    _instance!._dispose();
    _instance = null;
  }

  /// The gRPC client for communicating with the tether service
  late TetherServiceClient _client;

  /// The gRPC channel used for communication
  late ClientChannel _channel;

  // Configuration fields
  String? _localCloneHost;

  /// Private constructor
  TetherService._();

  /// Initialize the service
  Future<void> _initialize({String? localCloneHost}) async {
    _localCloneHost = localCloneHost;

    var effectiveCloneHost = 'grpc.mycl.one';

    if (kDebugMode && _localCloneHost != null && _localCloneHost!.isNotEmpty) {
      effectiveCloneHost = _localCloneHost!;
    }

    final credentials = ChannelCredentials.secure(
      onBadCertificate: (X509Certificate cert, String host) {
        // Allow self-signed certs only for the explicitly configured host
        return host == effectiveCloneHost;
      },
    );

    _channel = ClientChannel(
      effectiveCloneHost,
      port: 443,
      options: ChannelOptions(credentials: credentials),
    );
    _client = TetherServiceClient(_channel);

    // Set up any event listeners or subscriptions here
    // Example: _setupEventListeners();
  }

  /// Dispose of resources
  void _dispose() {
    // Close the gRPC channel
    _channel.shutdown();
  }

  /// Send an echo request to the tether service
  Future<EchoResponse> echo({List<Sense> senses = const []}) async {
    final request = EchoRequest()..senses.addAll(senses);
    try {
      // Generate a unique correlation ID using UUID v4
      final correlationId = const Uuid().v4();

      final response = await _client.echo(
        request,
        options: await _callOptions(correlationId),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Reverse geocode a location to an address using the tether backend.
  ///
  /// [latLng] is the location to reverse geocode. Optionally, [mapImage] can be provided.
  Future<ReverseGeocodeResponse> reverseGeocode({
    required LatLng latLng,
    List<int>? mapImage,
  }) async {
    if (_instance == null) {
      throw Exception('TetherService: Not initialized');
    }
    final request = ReverseGeocodeRequest()..latlng = latLng;
    if (mapImage != null) {
      request.mapImage = mapImage;
    }
    try {
      final correlationId = const Uuid().v4();

      final response = await _client.reverseGeocode(
        request,
        options: await _callOptions(correlationId),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get the underlying gRPC client (use with caution)
  TetherServiceClient get client => _client;
}
