import 'package:common/stable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:weave3/admin/portal/widgets/positions_view/feature_overlay.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart' as tether;

/// Widget to display a map image with position data and geo features overlay
class PositionsView extends StatefulWidget {
  /// The map image to display
  final ImageProvider image;

  /// The position data
  final tether.Positions positions;

  /// Parsed geo features data for the overlay
  final List<Map<String, dynamic>> features;

  /// Whether to show the feature overlay by default
  final bool disableOverlay;

  const PositionsView({
    super.key,
    required this.image,
    required this.positions,
    required this.features,
    this.disableOverlay = false,
  });

  @override
  State<PositionsView> createState() => _PositionsViewState();
}

class _PositionsViewState extends State<PositionsView> {
  static final log = Logger.instance;
  bool _showOverlay = false;

  @override
  void initState() {
    super.initState();
  }

  /// Converts positions data to JSON and copies it to the clipboard
  void _copyPositionsToClipboard(BuildContext context) {
    // Store position count to be used in callback
    final positionsCount = widget.positions.positions.length;

    // Create stable JSON representation using the Stable utility
    final jsonData = Stable.json(widget.positions);

    // Handle clipboard operations using a separate method to avoid context issues
    _performClipboardOperation(jsonData, positionsCount);
  }

  /// Handles the async clipboard operation without BuildContext issues
  Future<void> _performClipboardOperation(
      String jsonData, int positionsCount) async {
    try {
      // Copy to clipboard
      await Clipboard.setData(ClipboardData(text: jsonData));
      log.info('Copied $positionsCount positions to clipboard');

      // Show success message if widget is still mounted
      if (mounted) {
        _showSnackBar('$positionsCount positions copied to clipboard');
      }
    } catch (e) {
      log.error('Failed to copy positions data: $e');

      // Show error message if widget is still mounted
      if (mounted) {
        _showSnackBar('Error copying positions: $e');
      }
    }
  }

  /// Shows a snackbar with the given message
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Shows a full-size version of the map image in a dialog
  void _showFullSizeImage(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(16),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppBar(
                title: const Text('Map View'),
                centerTitle: true,
                leading: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              Flexible(
                child: InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: Image(
                    image: widget.image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        // Map view with overlay
        AspectRatio(
          aspectRatio: 1.0,
          child: widget.disableOverlay
              // When overlay is disabled, just show the image without gesture detection
              ? Image(image: widget.image, fit: BoxFit.cover)
              // When overlay is enabled, wrap in GestureDetector for toggle and copy functionality
              : GestureDetector(
                  onTap: () => setState(() => _showOverlay = !_showOverlay),
                  onLongPress: () => _copyPositionsToClipboard(context),
                  onDoubleTap: () => _showFullSizeImage(context),
                  child: Stack(
                    children: [
                      // Map image
                      Positioned.fill(
                        child: Image(image: widget.image, fit: BoxFit.cover),
                      ),
                      // Feature overlay
                      if (_showOverlay)
                        FeatureOverlay(
                          features: widget.features,
                          positions: widget.positions,
                        ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
