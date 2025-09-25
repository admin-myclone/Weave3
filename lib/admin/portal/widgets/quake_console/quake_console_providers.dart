import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/widgets/quake_console/quake_console_controller.dart';

/// Global [QuakeConsoleController] provider. Only one instance is ever created.
final quakeConsoleControllerProvider =
    ChangeNotifierProvider<QuakeConsoleController>((ref) {
  return QuakeConsoleController();
});

/// Derived provider that exposes only the open/closed boolean so widgets
/// depending on a simple bool don't rebuild for unrelated controller changes.
final quakeConsoleOpenProvider = Provider<bool>((ref) {
  return ref.watch(quakeConsoleControllerProvider).isOpen;
});
