import 'package:weave3/config/app_config.dart';
import 'package:weave3/main.dart' as app;

void main() {
  // Initialize app config for production flavor
  AppConfig(
    flavor: Flavor.production,
    appName: 'Weave',
    enableLogging: false, // Production logging might be different
    useLocalClone: false, // Production should not use local clone
    localCloneHost: null,
    skipGeoCache: false, // Production should never skip the cache
  );
  
  // Run the app
  app.main();
}
