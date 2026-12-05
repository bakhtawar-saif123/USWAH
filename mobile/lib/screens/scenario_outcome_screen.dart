import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class ScenarioOutcomeScreen extends StatelessWidget {
  const ScenarioOutcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Reflect on Your Choice",
    subtitle: "Explore the possible consequence and a related approved role-model lesson.",
    sections: ["Selected response and its pre-written consequence.", "Role Model Lens: approved Seerah item and verified reference.", "Optional practical takeaway."],
    buttonLabel: "Return to Scenarios",
    nextRoute: "/scenarios",
    image: "assets/images/seerah_mosque.jpg",
    activeTab: "Scenarios",
    note: "Store only the selected response type. Scenario outcomes are not AI-generated.",
  );
}
