import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class SeerahHomeScreen extends StatelessWidget {
  const SeerahHomeScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Seerah Explorer",
    subtitle: "Explore approved Seerah lessons by theme and discover how timeless guidance applies today.",
    sections: ["Family", "Crisis & Difficult Times", "Conflicts & Interpersonal Relations", "Character & Compassion"],
    buttonLabel: "Explore Categories",
    nextRoute: "/seerah-category",
    image: "assets/images/seerah_mosque.jpg",
    activeTab: "Seerah",
    note: "Explorer uses the same approved content corpus as Journey. No AI-generated stories.",
  );
}
