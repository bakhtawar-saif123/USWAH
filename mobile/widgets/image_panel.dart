import 'package:flutter/material.dart';
import 'uswah_theme.dart';

class ImagePanel extends StatelessWidget {
  const ImagePanel({super.key, required this.assetPath, this.height = 210, this.radius = 18, this.fit = BoxFit.cover});
  final String assetPath;
  final double height;
  final double radius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: SizedBox(
      height: height,
      width: double.infinity,
      child: Image.asset(
        assetPath, fit: fit,
        errorBuilder: (_, __, ___) => Container(
          color: UswahColors.paleSage,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.image_outlined, size: 34, color: UswahColors.green),
            const SizedBox(height: 8),
            Text('Add image asset:', style: UswahText.body(color: UswahColors.green, weight: FontWeight.w600)),
            Text(assetPath, textAlign: TextAlign.center, style: UswahText.body(size: 10)),
          ]),
        ),
      ),
    ),
  );
}
