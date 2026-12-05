import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class LearnSeerahScreen extends StatelessWidget {
  const LearnSeerahScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Seerah Lesson",
    subtitle: "A verified Seerah account connected to the current issue.",
    sections: ["Approved story summary placeholder", "Verified source references placeholder", "Modern Behavioral Translation placeholder", "Practical lesson for everyday life"],
    buttonLabel: "Reflect on This Lesson",
    nextRoute: "/journey-reflection",
    image: "assets/images/seerah_mosque.jpg",
    activeTab: "Journey",
    note: "Use the same reviewed corpus as Seerah Explorer. Do not depict the Prophet ﷺ.",
  );
}
