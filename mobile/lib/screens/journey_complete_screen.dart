import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class JourneyCompleteScreen extends StatelessWidget {
  const JourneyCompleteScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Journey Review",
    subtitle: "Your seven-day journey is complete. Review your progress and next recommended focus.",
    sections: ["Before vs after comparison.", "What felt easier or more challenging?", "If improved, move to the next ranked issue; otherwise offer a supportive adapted repeat."],
    buttonLabel: "Return to Dashboard",
    nextRoute: "/dashboard",
    image: null,
    activeTab: "Journey",
    note: "Progress is calculated from stored check-ins and formal assessment records.",
  );
}
