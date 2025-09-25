import 'package:flutter/material.dart';

/// A widget that displays an image from an ImageProvider.
class ImageView extends StatelessWidget {
  const ImageView({
    super.key,
    required this.imageProvider,
  });

  final ImageProvider<Object> imageProvider;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Image(
        image: imageProvider,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) =>
            Center(child: Text('Failed to load image: $error')),
      ),
    );
  }
}
