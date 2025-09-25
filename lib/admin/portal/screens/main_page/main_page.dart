import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/portal_controller.dart';
import 'package:weave3/admin/portal/screens/main_page/dynamic_fab.dart';
import 'package:weave3/admin/portal/screens/main_page/main_page_bottom_app_bar.dart';
import 'package:weave3/admin/portal/screens/main_page/main_page_view.dart';

// Provider for the current screen index
final indexProvider = StateProvider<int>((ref) => 0);

/// The main page of the Admin Portal.
class MainPage extends ConsumerStatefulWidget {
  const MainPage({super.key});

  @override
  ConsumerState<MainPage> createState() => _MainPageState();
}

class _MainPageState extends ConsumerState<MainPage> {
  late final PageController _pageController;
  late final PortalController _portalController;

  @override
  void initState() {
    super.initState();
    _portalController = PortalController();
    _pageController = PageController(initialPage: ref.read(indexProvider));
  }

  @override
  void dispose() {
    _pageController.dispose();
    _portalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log.info('Build MainPage');
    return Scaffold(
      extendBody: true,
      floatingActionButton: const DynamicFab(),
      floatingActionButtonLocation: const EndFloatHigher(),
      bottomNavigationBar: MainPageBottomAppBar(
        pageController: _pageController,
      ),
      body: MainPageView(
        pageController: _pageController,
        portalController: _portalController,
      ),
    );
  }
}
