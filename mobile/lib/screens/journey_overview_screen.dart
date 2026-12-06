import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class JourneyOverviewScreen extends StatelessWidget {
  const JourneyOverviewScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Your Journey",
    subtitle: "A personal path to learn, reflect, practice and grow.",
    sections: ["Current priority trait and assessment-identified sub-issue.", "Learn: approved Qur'an ayah, authentic Hadith and related Seerah story.", "Reflect: connect the lesson to a real-life experience.", "Practice: complete the seven-day challenge sequence."],
    buttonLabel: "Continue Journey",
    nextRoute: "/trait-details",
    image: "assets/images/journey_landscape.jpg",
    activeTab: "Journey",
    note: "Scenarios are optional additional practice and never block Journey progress.",
  );
}
