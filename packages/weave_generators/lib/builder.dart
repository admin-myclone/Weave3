import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';
import 'package:weave_generators/src/telemetry_generator.dart';

/// Creates a builder for generating telemetry code
Builder telemetryBuilder(BuilderOptions options) {
  return SharedPartBuilder([TelemetryGenerator()], 'weave');
}
