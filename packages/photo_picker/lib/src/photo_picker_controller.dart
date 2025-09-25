import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_picker/src/models/photo_asset.dart';
import 'package:pretty_logger/pretty_logger.dart';

/// Controller for the PhotoPicker
class PhotoPickerController extends ChangeNotifier {
  /// List of all available albums
  final List<AssetPathEntity> _albums = [];
  final _albumsNotifier = ValueNotifier<List<AssetPathEntity>>([]);
  
  /// The currently selected album
  AssetPathEntity? _currentAlbum;
  final _currentAlbumNotifier = ValueNotifier<AssetPathEntity?>(null);
  
  /// Assets in the current album
  final List<PhotoAsset> _assets = [];
  final _assetsNotifier = ValueNotifier<List<PhotoAsset>>([]);
  
  /// Selected assets
  final Set<String> _selectedAssetIds = <String>{};
  
  /// Maximum number of assets that can be selected
  final int maxAssets;
  
  /// Whether the picker is loading
  bool _isLoading = false;
  final _loadingNotifier = ValueNotifier<bool>(false);
  
  /// Whether the picker has been initialized
  bool _isInitialized = false;

  /// Create a PhotoPickerController
  PhotoPickerController({
    this.maxAssets = 10,
  });

  /// List of all available albums
  List<AssetPathEntity> get albums => _albums;
  ValueNotifier<List<AssetPathEntity>> get albumsNotifier => _albumsNotifier;
  
  /// The currently selected album
  AssetPathEntity? get currentAlbum => _currentAlbum;
  ValueNotifier<AssetPathEntity?> get currentAlbumNotifier => _currentAlbumNotifier;
  
  /// Assets in the current album
  List<PhotoAsset> get assets => _assets;
  ValueNotifier<List<PhotoAsset>> get assetsNotifier => _assetsNotifier;
  
  /// Selected assets
  List<PhotoAsset> get selectedAssets => _assets.where((asset) => _selectedAssetIds.contains(asset.id)).toList();
  
  /// Whether the picker is loading
  bool get isLoading => _isLoading;
  ValueNotifier<bool> get loadingNotifier => _loadingNotifier;
  
  /// Whether the picker has been initialized
  bool get isInitialized => _isInitialized;

  /// Initialize the controller
  Future<bool> initialize() async {
    if (_isInitialized) return true;
    
    _setLoading(true);
    try {
      // Permissions are handled in the main app
      // We just need to check if we have access
      final permission = await PhotoManager.requestPermissionExtend();
      if (!permission.isAuth) {
        log.warning('Photo permission denied: ${permission.name}');
        _setLoading(false);
        return false;
      }
      
      // Load albums
      await _loadAlbums();
      _isInitialized = true;
      _setLoading(false);
      return true;
    } catch (e) {
      log.severe('Error initializing PhotoPickerController: $e');
      _setLoading(false);
      return false;
    }
  }

  /// Load all albums
  Future<void> _loadAlbums() async {
    try {
      final albums = await PhotoManager.getAssetPathList(
        type: RequestType.image,
        onlyAll: false,
      );
      
      _albums.clear();
      _albums.addAll(albums);
      _albumsNotifier.value = List.from(_albums);
      
      if (_albums.isNotEmpty) {
        // Select the "All" album by default
        final allAlbum = _albums.firstWhere(
          (album) => album.isAll, 
          orElse: () => _albums.first
        );
        await selectAlbum(allAlbum);
      }
    } catch (e) {
      log.severe('Error loading albums: $e');
      _albums.clear();
      _albumsNotifier.value = [];
    }
  }

  /// Select an album and load its assets
  Future<void> selectAlbum(AssetPathEntity album) async {
    _setLoading(true);
    try {
      _currentAlbum = album;
      _currentAlbumNotifier.value = album;
      await _loadAssets();
    } catch (e) {
      log.severe('Error selecting album: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Load assets from the current album
  Future<void> _loadAssets() async {
    if (_currentAlbum == null) return;
    
    try {
      final assetEntities = await _currentAlbum!.getAssetListRange(
        start: 0,
        end: 100, // Load first 100 assets
      );
      
      final assets = assetEntities.map((entity) => PhotoAsset(entity)).toList();
      _assets.clear();
      _assets.addAll(assets);
      _assetsNotifier.value = List.from(_assets);
    } catch (e) {
      log.severe('Error loading assets: $e');
      _assets.clear();
      _assetsNotifier.value = [];
    }
  }

  /// Toggle selection of an asset
  void toggleAssetSelection(PhotoAsset asset) {
    final isSelected = _selectedAssetIds.contains(asset.id);
    log.info('Toggling selection for asset ${asset.id}, currently selected: $isSelected');
    
    if (isSelected) {
      _selectedAssetIds.remove(asset.id);
      log.info('Removed asset ${asset.id}, selected count: ${_selectedAssetIds.length}');
    } else {
      if (_selectedAssetIds.length < maxAssets) {
        _selectedAssetIds.add(asset.id);
        log.info('Added asset ${asset.id}, selected count: ${_selectedAssetIds.length}');
      } else {
        log.warning('Maximum number of assets selected: $maxAssets');
      }
    }
    
    log.info('Selected assets after toggle: $_selectedAssetIds');
    notifyListeners();
  }

  /// Check if an asset is selected
  bool isAssetSelected(PhotoAsset asset) {
    final isSelected = _selectedAssetIds.contains(asset.id);
    // Uncomment for detailed debugging
    // log.fine('Checking if asset ${asset.id} is selected: $isSelected');
    return isSelected;
  }

  /// Clear all selected assets
  void clearSelection() {
    _selectedAssetIds.clear();
    notifyListeners();
  }

  /// Set the loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    _loadingNotifier.value = loading;
    notifyListeners();
  }


  @override
  void dispose() {
    _albums.clear();
    _albumsNotifier.dispose();
    
    _assets.clear();
    _assetsNotifier.dispose();
    
    _selectedAssetIds.clear();
    
    _loadingNotifier.dispose();
    _currentAlbumNotifier.dispose();
    
    super.dispose();
  }
}
