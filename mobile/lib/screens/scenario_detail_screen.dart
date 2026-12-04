import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class ScenarioDetailScreen extends StatelessWidget {
  const ScenarioDetailScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "A Real-Life Situation",
    subtitle: "Read the situation and consider what response reflects the character you want to build.",
    sections: ["Situation text loaded from the approved scenario bank.", "Context tags: at home, with friends, at school/work.", "This is optional practice and does not change Journey progress."],
    buttonLabel: "Choose Your Response",
    nextRoute: "/scenario-response",
    image: null,
    activeTab: "Scenarios",
    note: "Use only approved scenario records; no runtime LLM generation.",
  );
}
