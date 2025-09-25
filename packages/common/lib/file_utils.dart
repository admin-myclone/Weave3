import 'dart:developer' as dev;
import 'dart:io';

/// Utilities for file operations.
class FileUtils {

  /// Atomically writes bytes to a file by first writing to a temporary file
  /// and then renaming it to the target file.
  ///
  /// Creates parent directories if they don't exist.
  static Future<void> writeFileAtomic(String path, List<int> bytes) async {
    final tempPath = '$path.tmp';
    final tempFile = File(tempPath);

    try {
      // Create parent directory if it doesn't exist
      await tempFile.parent.create(recursive: true);
      await tempFile.writeAsBytes(bytes);
      await tempFile.rename(path);
    } catch (e) {
      dev.log('Failed to write file atomically: $e', level: 1000, name: 'FileUtils');
      // Only clean up temp file if write failed (rename handles cleanup itself)
      if (e is! FileSystemException && await tempFile.exists()) {
        await tempFile.delete();
      }
      rethrow;
    }
  }
}
