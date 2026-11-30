import 'package:flutter/material.dart';
import '../widgets/uswah_logo.dart';
import '../widgets/image_panel.dart';
import '../widgets/primary_button.dart';
import '../widgets/uswah_theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: UswahColors.cream,
    body: SafeArea(child: Column(children: [
      const SizedBox(height: 14),
      const UswahLogo(width: 62, height: 62, showWordmark: true),
      const SizedBox(height: 12),
      Text('Real Guidance.\nLasting Change.', textAlign: TextAlign.center, style: UswahText.heading(size: 27)),
      Padding(
        padding: const EdgeInsets.fromLTRB(34, 10, 34, 14),
        child: Text("Build your character with the light of the Qur'an, the guidance of the Prophet ﷺ and the wisdom of the Seerah.",
          textAlign: TextAlign.center, style: UswahText.body(size: 12)),
      ),
      const Expanded(child: Padding(
        padding: EdgeInsets.only(top: 2),
        child: ImagePanel(assetPath: 'assets/images/welcome_mosque.jpg', height: 300, radius: 0),
      )),
      Padding(
        padding: const EdgeInsets.fromLTRB(25, 12, 25, 4),
        child: PrimaryButton(label: 'Get Started', onPressed: () => Navigator.pushNamed(context, '/onboarding-01')),
      ),
      TextButton(
        onPressed: () => Navigator.pushNamed(context, '/login'),
        child: RichText(text: TextSpan(style: UswahText.body(size: 10), children: const [
          TextSpan(text: 'Already have an account? '),
          TextSpan(text: 'Log In', style: TextStyle(color: UswahColors.green, fontWeight: FontWeight.bold)),
        ])),
      ),
    ])),
  );
}
