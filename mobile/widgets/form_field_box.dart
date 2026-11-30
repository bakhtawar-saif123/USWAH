import 'package:flutter/material.dart';
import 'uswah_theme.dart';

class FormFieldBox extends StatelessWidget {
  const FormFieldBox({super.key, required this.label, this.obscure = false, this.icon});
  final String label;
  final bool obscure;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: label,
        hintStyle: UswahText.body(size: 12),
        prefixIcon: icon == null ? null : Icon(icon, size: 19, color: UswahColors.muted),
        filled: true, fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: UswahColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: UswahColors.green),
        ),
      ),
    ),
  );
}
