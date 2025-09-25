import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/src/monitor/monitor_controller.dart';
import 'package:sense/src/sensors/image_sensor.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// Widget for gallery input in the monitor
class MonitorGallery extends ConsumerStatefulWidget {
  const MonitorGallery({super.key});

  @override
  ConsumerState<MonitorGallery> createState() => _MonitorGalleryState();
}

class _MonitorGalleryState extends ConsumerState<MonitorGallery> {
  bool _isSelecting = false;
  late final _notifier = ref.read(monitorControllerProvider.notifier);

  @override
  void initState() {
    super.initState();

    // If there are no images, open the gallery
    final senses = ref.read(monitorControllerProvider).senses;
    if (senses.isEmpty && !_isSelecting) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _selectImages();
        }
      });
    }
  }

  Future<void> _selectImages() async {
    if (_isSelecting) return;
    setState(() => _isSelecting = true);
    try {
      // Pass the BuildContext to open the native UI picker
      final senses = await ImageSensor.instance.select(context);
      if (!mounted) return;
      _notifier.setSenses(senses);
    } catch (e) {
      log.severe('Error selecting images: $e');
      rethrow;
    } finally {
      if (mounted) {
        setState(() => _isSelecting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final senses = ref.watch(monitorControllerProvider).senses;

    // If we have selected images, show the first one
    if (senses.isNotEmpty) {
      final sense = senses.first;
      if (sense.type == Sense_Type.TYPE_IMAGE) {
        return Image.memory(
          Uint8List.fromList(sense.data.image),
          height: kToolbarHeight,
          fit: BoxFit.contain,
        );
      }
    }

    // Show loading indicator while selecting
    if (_isSelecting) {
      return const Center(
        child: SizedBox(
          height: 32,
          width: 32,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    // Otherwise show the gallery icon
    return GestureDetector(
      onTap: _selectImages,
      child: const Icon(Icons.photo_library, size: 48),
    );
  }
}
