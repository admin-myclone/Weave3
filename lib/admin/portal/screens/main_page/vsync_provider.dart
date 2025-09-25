import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/widgets/quake_console/quake_console_controller.dart';
import 'package:weave3/admin/portal/widgets/quake_console/quake_console_providers.dart';

/// A widget that provides a [TickerProvider] to the [QuakeConsoleController]
class VsyncProvider extends ConsumerStatefulWidget {
  final Widget child;

  const VsyncProvider({super.key, required this.child});

  @override
  ConsumerState<VsyncProvider> createState() => _VsyncProviderState();
}

class _VsyncProviderState extends ConsumerState<VsyncProvider>
    with SingleTickerProviderStateMixin {
  late final QuakeConsoleController _consoleController;

  @override
  void initState() {
    super.initState();
    _consoleController = ref.read(quakeConsoleControllerProvider)..init(this);
  }

  @override
  void dispose() {
    _consoleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
