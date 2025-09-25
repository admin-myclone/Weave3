# Photo Picker

A simple photo picker for Flutter that uses the PhotoManager package.

## Features

- Simple, clean UI for selecting photos
- Album selection
- Multiple photo selection
- Thumbnail generation
- Permission handling
- Access to photo metadata (creation date, location, etc.)

## Usage

### Basic Usage

```dart
// Show the photo picker
final selectedAssets = await PhotoPicker.show(context);

if (selectedAssets != null && selectedAssets.isNotEmpty) {
  // Use the selected assets
  for (final asset in selectedAssets) {
    final bytes = await asset.getOriginalBytes();
    // Do something with the bytes
  }
}
```

### Custom Usage

```dart
PhotoPicker(
  maxAssets: 5,
  title: 'Select Images',
  onSelect: (assets) {
    // Handle selected assets
  },
  onCancel: () {
    // Handle cancel
  },
)
```

## Permissions

This package requires photo library permissions:

### iOS

Add the following to your `Info.plist`:

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>This app requires access to your photo library to read images.</string>
```

### Android

Add the following to your `AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
```

For Android 13 and above, add:

```xml
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
```
