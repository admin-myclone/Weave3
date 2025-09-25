import 'dart:async';
import 'dart:io';

import 'package:auth_user/auth_user.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/screens/settings_page/log_settings_section.dart';
import 'package:weave3/config/tweaks.dart';

/// A settings screen for the Weave app that combines tools and tweaks
class SettingsPage extends StatefulWidget {
  /// Static route name for navigation
  static const String routeName = '/settings';

  /// Constructor
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Stream subscription for tweaks changes
  late final StreamSubscription<String> _tweaksSubscription;

  @override
  void initState() {
    super.initState();
    // Listen for changes to tweaks
    _tweaksSubscription = Tweaks.instance.changes.listen(_onTweakChanged);
  }

  @override
  void dispose() {
    _tweaksSubscription.cancel();
    super.dispose();
  }

  // Handle changes from the Tweaks system
  void _onTweakChanged(String tweakKey) {
    if (tweakKey == 'reset') {
      // For reset, we exit the app to apply all default settings on next start
      // Show a brief message before exiting
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tweaks reset. Restarting app...')),
        );
        // Wait a moment to show the message, then exit
        Future.delayed(const Duration(seconds: 1), () => exit(0));
      } else {
        // If not mounted, just exit directly
        exit(0);
      }
    } else {
      // For all other tweaks, just refresh the UI
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          // Map Tweaks section
          SwitchListTile(
            title: const Text('Skip Map Tile Cache'),
            subtitle: const Text('Always download fresh map tiles'),
            value: Tweaks.instance.skipMapTileCache,
            onChanged: (value) {
              log.info('Settings: Setting map cache skipping to $value');
              // Let the Tweaks system handle the update
              // Our UI will update via the changes stream subscription
              Tweaks.instance.setSkipMapTileCache(value);
            },
          ),
          SwitchListTile(
            title: const Text('Skip Reverse Geocode Cache'),
            subtitle: const Text('Always fetch fresh location data'),
            value: Tweaks.instance.skipReverseCache,
            onChanged: (value) {
              log.info('Settings: Setting reverse cache skipping to $value');
              Tweaks.instance.setSkipReverseCache(value);
            },
          ),
          const Divider(),

          // Logging section
          const LogSettingsSection(),
          const Divider(),

          // Account section
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            subtitle: const Text('Sign out of your account'),
            onTap: () async {
              log.info('Settings: Logout tapped');
              await AuthUser.instance.signOut();
              if (context.mounted) {
                Navigator.popUntil(context, (route) => route.isFirst);
              }
            },
          ),
          const Divider(),

          // Data management section
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text('Delete All Data'),
            subtitle: const Text('Clear all app data and restart'),
            onTap: () => _confirmAndDelete(tempOnly: false),
          ),
          ListTile(
            leading: const Icon(Icons.cleaning_services, color: Colors.orange),
            title: const Text('Delete Temporary Data'),
            subtitle: const Text('Clear cache and restart'),
            onTap: () => _confirmAndDelete(tempOnly: true),
          ),
          ListTile(
            leading: const Icon(Icons.restore, color: Colors.blue),
            title: const Text('Reset Tweaks'),
            subtitle: const Text('Reset all tweaks to default values'),
            onTap: _resetTweaks,
          ),
        ],
      ),
    );
  }

  /// Reset all tweaks to default values
  Future<void> _resetTweaks() async {
    final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Reset Tweaks'),
            content: const Text('Reset all tweaks to default values?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Reset'),
              ),
            ],
          ),
        ) ??
        false;

    if (!confirmed) return;

    // Just call resetAll() - the change stream will handle the exit
    await Tweaks.instance.resetAll();
    // The app will exit when we receive the 'reset' key via _onTweakChanged
  }

  /// Show confirmation dialog and delete data if confirmed
  Future<void> _confirmAndDelete({required bool tempOnly}) async {
    final title = tempOnly ? 'Delete Temporary Data' : 'Delete All Data';
    final content = tempOnly
        ? 'Delete all temporary data? This will clear the cache but preserve your settings.'
        : 'Delete all data? This action cannot be undone.';

    final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),
            content: Text(content),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child:
                    const Text('Delete', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ) ??
        false;

    if (!confirmed) return;

    try {
      if (tempOnly) {
        final tempDir = await getTemporaryDirectory();
        await _deleteDirectoryContents(tempDir);
      } else {
        final appDir = await getApplicationDocumentsDirectory();
        final tempDir = await getTemporaryDirectory();
        await _deleteDirectoryContents(appDir);
        await _deleteDirectoryContents(tempDir);
      }

      // Show success message before exiting
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$title successful. Restarting app...')),
      );

      // Wait a moment to show the message, then exit
      await Future.delayed(const Duration(seconds: 1));
      exit(0);
    } catch (e) {
      log.severe('Failed to delete data: $e');
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  /// Helper method to delete all contents of a directory
  Future<void> _deleteDirectoryContents(Directory directory) async {
    log.info('Clearing directory: ${directory.path}');
    final entries = directory.listSync(recursive: false);
    for (final entry in entries) {
      try {
        if (entry is Directory) {
          await entry.delete(recursive: true);
        } else if (entry is File) {
          await entry.delete();
        }
      } catch (e) {
        log.warning('Failed to delete ${entry.path}: $e');
      }
    }
  }
}
