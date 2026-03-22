import 'package:flutter/material.dart';
import 'app_image.dart';

class ParallaxImage extends StatelessWidget {
  final String? imageUrl;
  final double parallaxOffset;
  final double height;
  final BoxFit fit;

  const ParallaxImage({
    super.key,
    required this.imageUrl,
    this.parallaxOffset = 0.0,
    this.height = 300,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ClipRect(
        child: Transform.translate(
          offset: Offset(parallaxOffset * 30, 0),
          child: AppImage(
            imageUrl: imageUrl,
            width: double.infinity,
            height: height + 60,
            fit: fit,
          ),
        ),
      ),
    );
  }
}
