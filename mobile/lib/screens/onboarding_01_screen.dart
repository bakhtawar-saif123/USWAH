import 'package:flutter/material.dart';
import '../widgets/image_panel.dart';
import '../widgets/primary_button.dart';
import '../widgets/uswah_theme.dart';

class Onboarding01Screen extends StatelessWidget {
  const Onboarding01Screen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: UswahColors.green,
    body: SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 35),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Text('Small Steps.\nBig Changes.', style: UswahText.heading(size: 29, color: UswahColors.cream))),
      Padding(padding: const EdgeInsets.fromLTRB(25, 14, 25, 18),
        child: Text("It's not about being perfect,\nit's about making progress.",
          style: UswahText.body(size: 12, color: UswahColors.cream))),
      const Expanded(child: ImagePanel(assetPath: 'assets/images/onboarding_mosque_night.jpg', height: 400, radius: 0)),
      const SizedBox(height: 16),
      const _Dots(active: 0),
      Padding(padding: const EdgeInsets.fromLTRB(25, 16, 25, 25),
        child: PrimaryButton(label: 'Next', background: UswahColors.cream, foreground: UswahColors.green,
          onPressed: null == null ? () => Navigator.pushNamed(context, '/onboarding-02') : () {})),
    ])),
  );
}
class _Dots extends StatelessWidget {
  const _Dots({required this.active});
  final int active;
  @override
  Widget build(BuildContext context) => Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) =>
    Container(width: i == active ? 22 : 8, height: 8, margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(color: i == active ? UswahColors.gold : UswahColors.sage.withOpacity(.65),
        borderRadius: BorderRadius.circular(8)))));
}
