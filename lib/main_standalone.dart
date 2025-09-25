import 'package:weave3/config/app_config.dart';
import 'package:weave3/main.dart' as app;

void main() {
  // Initialize app config for standalone flavor
  AppConfig(
    flavor: Flavor.standalone,
    appName: 'Weave Alpha',
    enableLogging: true,
    useLocalClone: false, // Standalone should typically not use local clone
    localCloneHost: null,
    skipGeoCache: false, // Standalone should generally use cache
  );
  
  // Run the app
  app.main();
}
