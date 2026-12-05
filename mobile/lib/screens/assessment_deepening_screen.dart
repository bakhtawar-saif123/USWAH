import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class AssessmentDeepeningScreen extends StatelessWidget {
  const AssessmentDeepeningScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "A Little More About You",
    subtitle: "Follow-up questions are selected according to the screening responses.",
    sections: ["Trait focus is selected by assessment scores, not by manual user selection.", "Question cards are loaded from the approved adaptive question bank.", "Progress indicator shows the current assessment stage."],
    buttonLabel: "Continue",
    nextRoute: "/assessment-root-cause",
    image: null,
    activeTab: null,
    note: "Adaptive branching and scoring require backend logic.",
  );
}
