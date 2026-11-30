import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class FinalAssessmentScreen extends StatelessWidget {
  const FinalAssessmentScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Your 7-Day Review",
    subtitle: "Complete the second formal assessment to compare your progress.",
    sections: ["Repeat the same relevant measurement used before the challenge.", "Compare before and after responses.", "Show a supportive progress summary without diagnosis."],
    buttonLabel: "View My Progress",
    nextRoute: "/journey-complete",
    image: "assets/images/growth_illustration.png",
    activeTab: "Journey",
    note: "This is the only formal post-journey assessment; do not add an assessment after each daily challenge.",
  );
}
