import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_picker/src/models/photo_asset.dart';
import 'package:photo_picker/src/photo_picker_controller.dart';

/// A photo picker widget that uses PhotoManager
class PhotoPicker extends StatefulWidget {
  /// Maximum number of assets that can be selected
  final int maxAssets;

  /// Callback when assets are selected
  final Function(List<PhotoAsset> assets) onSelect;

  /// Callback when the picker is cancelled
  final VoidCallback? onCancel;

  /// Title of the picker
  final String title;

  /// Whether to show the app bar
  final bool showAppBar;

  /// Create a PhotoPicker
  const PhotoPicker({
    super.key,
    this.maxAssets = 10,
    required this.onSelect,
    this.onCancel,
    this.title = 'Select Photos',
    this.showAppBar = true,
  });

  /// Show the photo picker as a modal bottom sheet
  static Future<List<PhotoAsset>?> show(
    BuildContext context, {
    int maxAssets = 10,
    String title = 'Select Photos',
  }) async {
    return await showModalBottomSheet<List<PhotoAsset>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (context, scrollController) => ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: PhotoPicker(
            maxAssets: maxAssets,
            title: title,
            onSelect: (assets) {
              Navigator.of(context).pop(assets);
            },
            onCancel: () {
              Navigator.of(context).pop();
            },
          ),
        ),
      ),
    );
  }

  @override
  State<PhotoPicker> createState() => _PhotoPickerState();
}

class _PhotoPickerState extends State<PhotoPicker> {
  late final PhotoPickerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PhotoPickerController(maxAssets: widget.maxAssets);
    _initialize();
  }

  Future<void> _initialize() async {
    await _controller.initialize();
    // Permissions are handled in the main app
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(widget.title),
              actions: [
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final selectedAssets = _controller.selectedAssets;
                    return TextButton(
                      onPressed: () {
                        widget.onSelect(selectedAssets);
                      },
                      child: Text(
                        'Done (${selectedAssets.length}/${widget.maxAssets})',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ],
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: widget.onCancel,
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(48),
                child: _buildAlbumSelector(),
              ),
            )
          : null,
      body: ValueListenableBuilder<bool>(
        valueListenable: _controller.loadingNotifier,
        builder: (context, isLoading, _) {
          if (isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ValueListenableBuilder<List<PhotoAsset>>(
            valueListenable: _controller.assetsNotifier,
            builder: (context, assets, _) {
              if (assets.isEmpty) {
                return const Center(child: Text('No photos found'));
              }

              return _buildGridView();
            },
          );
        },
      ),
    );
  }

  Widget _buildAlbumSelector() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          height: 48,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButton<AssetPathEntity>(
            value: _controller.currentAlbum,
            hint: const Text('Select Album'),
            underline: const SizedBox(),
            onChanged: (album) {
              if (album != null) {
                _controller.selectAlbum(album);
              }
            },
            items: _controller.albums.map((album) {
              return DropdownMenuItem<AssetPathEntity>(
                value: album,
                child: FutureBuilder<int>(
                  future: album.assetCountAsync,
                  builder: (context, snapshot) {
                    final count = snapshot.data ?? 0;
                    return Text('${album.name} ($count)');
                  },
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildGridView() {
    return ValueListenableBuilder<List<PhotoAsset>>(
      valueListenable: _controller.assetsNotifier,
      builder: (context, assets, _) {
        return GridView.builder(
          padding: const EdgeInsets.all(1),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 1,
            crossAxisSpacing: 1,
          ),
          itemCount: assets.length,
          itemBuilder: (context, index) {
            final asset = assets[index];
            return _AssetGridItem(
              asset: asset,
              controller: _controller,
            );
          },
        );
      },
    );
  }
}

/// A grid item for displaying a photo asset
class _AssetGridItem extends StatefulWidget {
  final PhotoAsset asset;
  final PhotoPickerController controller;

  const _AssetGridItem({
    required this.asset,
    required this.controller,
  });

  @override
  State<_AssetGridItem> createState() => _AssetGridItemState();
}

class _AssetGridItemState extends State<_AssetGridItem> {
  @override
  Widget build(BuildContext context) {
    // Get selection state directly from controller
    final isSelected = widget.controller.isAssetSelected(widget.asset);

    return GestureDetector(
      onTap: () {
        widget.controller.toggleAssetSelection(widget.asset);
        // Rebuild this widget when selection changes
        setState(() {});
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          widget.asset.assetWidget(),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Colors.white.withAlpha(179),
                border: Border.all(
                  color: Colors.white,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
          // Add semi-transparent overlay for selected items
          if (isSelected)
            Positioned.fill(
              child: Container(
                color: Colors.white.withAlpha(77),
              ),
            ),
        ],
      ),
    );
  }
}
