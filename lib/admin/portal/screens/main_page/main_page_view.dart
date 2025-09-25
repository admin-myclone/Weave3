import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/portal_controller.dart';
import 'package:weave3/admin/portal/screens/echoes_page/echoes_page.dart';
import 'package:weave3/admin/portal/screens/geo_features_page/geo_features_debug_page.dart';
import 'package:weave3/admin/portal/screens/main_page/keep_alive_page.dart';
import 'package:weave3/admin/portal/screens/main_page/main_page.dart';
import 'package:weave3/admin/portal/screens/main_page/vsync_provider.dart';
import 'package:weave3/admin/portal/screens/senses_page/senses_page.dart';
import 'package:weave3/admin/portal/screens/settings_page/settings_page.dart';
import 'package:weave3/admin/portal/widgets/log_viewer/log_viewer_widget.dart';
import 'package:weave3/admin/portal/widgets/quake_console/quake_console.dart';

class MainPageView extends ConsumerWidget {
  final PageController pageController;
  final PortalController portalController;

  const MainPageView({
    super.key,
    required this.pageController,
    required this.portalController,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    log.info('Building MainPageView');
    return StreamBuilder<DateTime>(
      stream: Chain.instance.blockWritten,
      builder: (context, snapshot) {
        log.info('Building MainPageView stream builder');
        // Handle only error state explicitly, like FeedLoader
        if (snapshot.hasError) {
          log.severe('Error listening to block stream: ${snapshot.error}');
          // Use ErrorWidget like FeedLoader
          return Center(child: ErrorWidget(snapshot.error.toString()));
        }

        // Return the main UI in all other cases (connecting, active, no data yet)
        return VsyncProvider(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.shade100,
                  Colors.blue.shade200,
                  Colors.blue.shade300,
                  Colors.blue.shade400,
                  Colors.blue.shade500,
                  Colors.blue.shade600,
                  Colors.blue.shade700,
                  Colors.blue.shade800,
                ],
              ),
            ),
            child: Stack(
              // Make sure the QuakeConsole is on top with proper clipping
              clipBehavior: Clip.none,
              fit: StackFit.expand,
              children: [
                // Main content
                SafeArea(
                  child: PageView(
                    controller: pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: (index) {
                      ref.read(indexProvider.notifier).state = index;
                    },
                    children: [
                      KeepAlivePage(
                        child: SensesPage(portalController: portalController),
                      ),
                      const KeepAlivePage(child: EchoesPage()),
                      const KeepAlivePage(child: GeoFeaturesDebugPage()),
                      const KeepAlivePage(child: SettingsPage()),
                    ],
                  ),
                ),
                // Quake-style console overlay
                const QuakeConsole(child: LogViewerWidget()),
              ],
            ),
          ),
        );
      },
    );
  }
}
