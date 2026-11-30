import 'package:flutter/material.dart';
import 'uswah_theme.dart';

class UswahLogo extends StatelessWidget {
  const UswahLogo({super.key, this.width = 72, this.height = 72, this.showWordmark = false});
  final double width;
  final double height;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/uswah_logo.png',
      width: width,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.spa_rounded, size: width * .68, color: UswahColors.green),
          if (showWordmark)
            Text('USWAH', style: UswahText.body(size: 14, color: UswahColors.green, weight: FontWeight.w700)),
        ],
      ),
    );
  }
}
