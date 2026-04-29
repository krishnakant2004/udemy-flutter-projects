import 'package:flutter/material.dart';

class AssetImageWithLoader extends StatefulWidget {
  final String assetPath;
  final Widget placeholder;
  final BoxFit fit;

  const AssetImageWithLoader({
    Key? key,
    required this.assetPath,
    required this.placeholder,
    this.fit = BoxFit.cover,
  }) : super(key: key);

  @override
  _AssetImageWithLoaderState createState() => _AssetImageWithLoaderState();
}

class _AssetImageWithLoaderState extends State<AssetImageWithLoader> {
  bool _isLoaded = true;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (!_isLoaded)
          widget.placeholder, // Show placeholder while loading

        Image.asset(
          widget.assetPath,
          fit: widget.fit,
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded) {
              _isLoaded = true;
              return child;
            }
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: frame != null
                  ? child
                  : widget.placeholder, // Switch to the image when it's loaded
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return const Center(child: Icon(Icons.error)); // Handle error
          },
        ),
      ],
    );
  }
}
