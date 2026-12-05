import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/uswah_logo.dart';
import '../widgets/uswah_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  Timer? timer;
  @override
  void initState() {
    super.initState();
    timer = Timer(const Duration(seconds: 2), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/welcome');
    });
  }
  @override
  void dispose() { timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: UswahColors.cream,
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const UswahLogo(width: 92, height: 92, showWordmark: true),
      const SizedBox(height: 22),
      Text('Better You • Brighter Ummah', style: UswahText.body(size: 12, color: UswahColors.green)),
    ])),
  );
}
