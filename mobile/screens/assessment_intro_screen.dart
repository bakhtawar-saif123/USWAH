import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class AssessmentIntroScreen extends StatelessWidget {
  const AssessmentIntroScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Let's Understand You Better",
    subtitle: "A short adaptive assessment helps identify the areas where you would most benefit from support.",
    sections: ["Stage 1: situation-based screening", "Stage 2: relevant follow-up questions", "Stage 3: root-cause identification for the leading trait", "Your answers create a ranked priority profile."],
    buttonLabel: "Start Assessment",
    nextRoute: "/assessment-screening",
    image: "assets/images/growth_illustration.png",
    activeTab: null,
    note: "Question wording and scoring must come from your reviewed assessment bank.",
  );
}
