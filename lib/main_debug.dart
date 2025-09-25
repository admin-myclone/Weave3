import 'package:weave3/config/app_config.dart';
import 'package:weave3/main.dart' as app;

void main() {
  // Initialize AppConfig for the debug flavor
  AppConfig(
    flavor: Flavor.debug,
    appName: 'Weave Debug',
    enableLogging: true,
    useLocalClone:
        const bool.fromEnvironment('USE_LOCAL_CLONE', defaultValue: false),
    localCloneHost: const String.fromEnvironment('LOCAL_CLONE_HOST'),
    skipGeoCache:
        const bool.fromEnvironment('SKIP_GEO_CACHE', defaultValue: false),
    skipMapTileCache:
        const bool.fromEnvironment('SKIP_MAP_TILE_CACHE', defaultValue: false),
  );

  // Run the main app
  app.main();
}
