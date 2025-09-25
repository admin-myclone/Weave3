import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pretty_logger/pretty_logger.dart';

/// Debug utilities for data deletion
class DataDelete {
  /// Debug menu that only shows in debug mode
  static Widget deleteButton(BuildContext context) {
    assert(kDebugMode, 'This menu should only be used in debug mode');
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu),
      tooltip: 'Debug Menu',
      onSelected: (value) async {
        if (value == 'delete_all') {
          final confirmed = await _confirm(context);
          if (!context.mounted) return;
          if (confirmed) {
            final appDir = await getApplicationDocumentsDirectory();
            final tempDir = await getTemporaryDirectory();
            await _deleteDirectoryContents(appDir);
            await _deleteDirectoryContents(tempDir);
            await Future.delayed(const Duration(seconds: 1));
            exit(0);
          }
        } else if (value == 'delete_temp') {
          final tempDir = await getTemporaryDirectory();
          await _deleteDirectoryContents(tempDir);
          await Future.delayed(const Duration(seconds: 1));
          exit(0);
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem<String>(
          value: 'delete_all',
          child: Row(
            children: [
              Icon(Icons.delete_forever, color: Colors.red),
              SizedBox(width: 8),
              Text('Delete All'),
            ],
          ),
        ),
        const PopupMenuItem<String>(
          value: 'delete_temp',
          child: Row(
            children: [
              Icon(Icons.cleaning_services, color: Colors.orange),
              SizedBox(width: 8),
              Text('Delete Temp'),
            ],
          ),
        ),
      ],
    );
  }

  /// Show confirmation dialog before deleting data
  static Future<bool> _confirm(BuildContext context,
      {bool tempOnly = false}) async {
    final title = tempOnly ? 'Delete Temporary Data' : 'Delete All Data';
    final content = tempOnly
        ? 'Delete all temporary data? This will clear the cache but preserve your settings.'
        : 'Delete all data? This action cannot be undone.';

    return await showDialog<bool>(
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
  }

  /// Helper method to delete all contents of a directory
  static Future<void> _deleteDirectoryContents(Directory directory) async {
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
        // Continue with other entries even if one fails
      }
    }
    log.info('Directory contents deleted successfully: ${directory.path}');
  }
}
