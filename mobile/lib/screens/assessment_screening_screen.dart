import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class AssessmentScreeningScreen extends StatelessWidget {
  const AssessmentScreeningScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Everyday Situations",
    subtitle: "Rate how strongly each situation would affect you. The assessment covers Anger, Impatience, Stress and Anxiety.",
    sections: ["Example question card: a short everyday situation from the approved question bank.", "Response scale: 0 Not at all · 1 A little · 2 Somewhat · 3 Quite a lot · 4 Very strongly", "Safety check is handled before normal assessment processing."],
    buttonLabel: "Continue",
    nextRoute: "/assessment-deepening",
    image: null,
    activeTab: null,
    note: "Replace sample prompt with the approved, reviewed question-bank item. This prototype does not calculate clinical scores.",
  );
}
