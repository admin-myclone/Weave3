import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pulse/widgets/pulse_visualizer.dart';
import 'package:weave3/admin/portal/screens/main_page/action_icon_button.dart';
import 'package:weave3/admin/portal/widgets/quake_console/quake_console_providers.dart';
import 'package:weave3/admin/portal/widgets/sequential_dash_progress_indicator.dart';

/// The bottom app bar for the main page.
class MainPageBottomAppBar extends ConsumerWidget {
  // Re-add the static list definition with titles
  static final _bottomBarItems = [
    (icon: Icons.list_alt, color: Colors.deepPurple[400]),
    (icon: Icons.multitrack_audio, color: Colors.teal[400]),
    (icon: Icons.explore, color: Colors.indigo[400]),
    (icon: Icons.settings, color: Colors.blueGrey[400]),
  ];

  final PageController pageController;

  const MainPageBottomAppBar({super.key, required this.pageController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Re-add theme variable definition
    final theme = Theme.of(context);

    // Function to navigate and potentially update state if needed
    void goToPage(int index) {
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }

    // Extracted BottomAppBar logic
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Operation progress indicator at the top edge of the BottomAppBar
        SequentialDashProgressIndicator(
          color: theme.colorScheme.outlineVariant,
        ),
        // Main BottomAppBar content
        BottomAppBar(
          color: Colors.white10,
          elevation: 0,
          padding: const EdgeInsets.only(left: 16.0),
          child: Row(
            children: <Widget>[
              Consumer(
                builder: (context, ref, _) {
                  return ToggleTextButton(
                    text: '~',
                    style: const TextStyle(
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                    isOn: ref.watch(quakeConsoleOpenProvider),
                    onToggle: (_) {
                      ref.read(quakeConsoleControllerProvider).toggle();
                    },
                  );
                },
              ),
              const SizedBox(width: 16.0),
              const PulseVisualizer(),
              const Spacer(),
              // Use asMap().entries for enumeration
              ..._bottomBarItems.asMap().entries.expand((entry) {
                final index = entry.key;
                final item = entry.value;
                return [
                  ActionIconButton(
                    icon: item.icon,
                    color: item.color,
                    onPressed: () => goToPage(index),
                    targetIndex: index,
                  ),
                  const SizedBox(width: 16.0),
                ];
              }),
            ],
          ),
        ),
      ],
    );
  }
}
