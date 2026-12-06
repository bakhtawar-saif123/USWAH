import 'package:flutter/material.dart';
import '../widgets/image_panel.dart';
import '../widgets/primary_button.dart';
import '../widgets/uswah_theme.dart';

class Onboarding03Screen extends StatelessWidget {
  const Onboarding03Screen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: UswahColors.cream,
    body: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(25, 28, 25, 20), child: Column(children: [
      Text('Build the Character\nYou Aspire To.', textAlign: TextAlign.center, style: UswahText.heading(size: 27)),
      const SizedBox(height: 12),
      Text('Understand your struggles, choose better responses, and grow with purpose.',
        textAlign: TextAlign.center, style: UswahText.body(size: 12)),
      const SizedBox(height: 20),
      const Expanded(child: ImagePanel(assetPath: 'assets/images/sunrise_path.jpg', height: 420, radius: 18)),
      const SizedBox(height: 16),
      const _Dots3(active: 2),
      const SizedBox(height: 16),
      PrimaryButton(label: "Let's Begin", onPressed: () => Navigator.pushNamed(context, '/signup')),
    ]))),
  );
}
class _Dots3 extends StatelessWidget {
  const _Dots3({required this.active});
  final int active;
  @override
  Widget build(BuildContext context) => Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) =>
    Container(width: i == active ? 22 : 8, height: 8, margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(color: i == active ? UswahColors.gold : UswahColors.sage,
        borderRadius: BorderRadius.circular(8)))));
}
