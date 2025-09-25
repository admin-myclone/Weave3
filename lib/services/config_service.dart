import "package:cloud_firestore/cloud_firestore.dart";
import 'package:firebase_core/firebase_core.dart';
import "package:pretty_logger/pretty_logger.dart";

/// Service for managing configuration and API keys
/// Provides access API keys stored in Firestore (with offline persistence).
class ConfigService {
  // Singleton instance
  static final ConfigService instance = ConfigService._();

  // Constants for config keys
  static const String kMapboxToken = "MAPBOX_ACCESS_TOKEN";

  // No cache - always read from source for latest values

  // Private constructor
  ConfigService._();

  /// Initialize the service
  Future<void> init() async {
    // Enable Firestore offline persistence
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );

    log.info("ConfigService: Initialized with offline persistence");
  }

  /// Load API keys from Firestore
  Future<String?> _loadFromFirestore(String key) async {
    try {
      // Explicitly connect to the 'weave' database
      final firestore = FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'weave');
      final configDoc =
          await firestore.collection("config").doc("api_keys").get();
      if (configDoc.exists && configDoc.data() != null) {
        final data = configDoc.data()!;
        if (data.containsKey(key)) {
          log.info("ConfigService: Loaded $key from Firestore");
          return data[key];
        } else {
          log.warning("ConfigService: $key not found in Firestore");
        }
      }
    } catch (e) {
      log.warning("ConfigService: Error loading $key from Firestore: $e");
    }
    return null;
  }

  /// Get an API key by its identifier
  /// Returns the key if found, empty string otherwise
  /// Checks Firestore (with offline support)
  Future<String> getApiKey(String key) async {
    // Then try Firestore (production)
    final firestoreValue = await _loadFromFirestore(key);
    if (firestoreValue != null && firestoreValue.isNotEmpty) {
      return firestoreValue;
    }

    // Not found in any source
    log.warning("ConfigService: Key '$key' not found in any source");
    return "";
  }
}
