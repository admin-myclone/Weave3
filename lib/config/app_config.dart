enum Flavor {
  debug,
  standalone,
  production,
}

class AppConfig {
  final Flavor flavor;
  final String appName;
  final bool enableLogging;
  final bool useLocalClone;
  final String? localCloneHost;
  final bool skipGeoCache;
  final bool skipMapTileCache;

  static AppConfig? _instance;

  factory AppConfig({
    required Flavor flavor,
    required String appName,
    bool enableLogging = true,
    bool useLocalClone = false,
    String? localCloneHost,
    bool skipGeoCache = false,
    bool skipMapTileCache = false,
  }) {
    // Validate that localCloneHost is provided when useLocalClone is true
    if (useLocalClone && (localCloneHost == null || localCloneHost.isEmpty)) {
      throw ArgumentError(
          'localCloneHost must be provided when useLocalClone is true');
    }

    _instance ??= AppConfig._internal(
      flavor: flavor,
      appName: appName,
      enableLogging: enableLogging,
      useLocalClone: useLocalClone,
      localCloneHost: localCloneHost,
      skipGeoCache: skipGeoCache,
      skipMapTileCache: skipMapTileCache,
    );

    return _instance!;
  }

  AppConfig._internal({
    required this.flavor,
    required this.appName,
    required this.enableLogging,
    required this.useLocalClone,
    this.localCloneHost,
    required this.skipGeoCache,
    required this.skipMapTileCache,
  });

  static AppConfig get instance {
    if (_instance == null) {
      throw Exception(
          'AppConfig must be initialized before accessing instance');
    }
    return _instance!;
  }

  bool get isDebug => flavor == Flavor.debug;
  bool get isStandalone => flavor == Flavor.standalone;
  bool get isProduction => flavor == Flavor.production;

  @override
  String toString() {
    return 'AppConfig(flavor: $flavor, appName: $appName, enableLogging: $enableLogging, '
        'useLocalClone: $useLocalClone, localCloneHost: $localCloneHost, '
        'skipGeoCache: $skipGeoCache, skipMapTileCache: $skipMapTileCache)';
  }
}
