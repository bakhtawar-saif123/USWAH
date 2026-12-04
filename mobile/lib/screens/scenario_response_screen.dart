import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class ScenarioResponseScreen extends StatelessWidget {
  const ScenarioResponseScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "What Would You Do?",
    subtitle: "Choose the response that most closely matches what you might do.",
    sections: ["Reactive response · pre-written option", "Avoidant response · pre-written option", "Sunnah-aligned response · pre-written option"],
    buttonLabel: "See Reflection",
    nextRoute: "/scenario-outcome",
    image: null,
    activeTab: "Scenarios",
    note: "Do not preselect the Sunnah-aligned response. Each option's consequence is pre-written.",
  );
}
