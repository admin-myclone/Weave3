export 'monitor_gallery.dart';
export 'monitor_keyboard.dart';
export 'monitor_mic.dart';
export 'monitor_none.dart';
export 'monitor_position.dart';

/// Enum for the type of input to display in the monitor.
enum SenseInputType {
  /// No input, just display the current sense.
  none,

  /// Keyboard input.
  keyboard,

  /// Microphone input.
  mic,

  /// Gallery input.
  gallery,

  /// Position input.
  position,
}
