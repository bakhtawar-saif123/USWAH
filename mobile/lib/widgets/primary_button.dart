import 'package:flutter/material.dart';
import 'uswah_theme.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed, this.background = UswahColors.green, this.foreground = Colors.white});
  final String label;
  final VoidCallback onPressed;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity, height: 52,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: background, foregroundColor: foreground,
        elevation: 0, shape: const StadiumBorder(),
      ),
      child: Text(label, style: UswahText.body(size: 14, color: foreground, weight: FontWeight.w700)),
    ),
  );
}
