import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class ScenariosHomeScreen extends StatelessWidget {
  const ScenariosHomeScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Real-Life Scenarios",
    subtitle: "Practice thinking through everyday dilemmas. Scenarios are optional and separate from your Journey.",
    sections: ["Anger & Conflict", "Impatience & Waiting", "Stress & Pressure", "Anxiety & Uncertainty"],
    buttonLabel: "Browse Scenarios",
    nextRoute: "/scenario-detail",
    image: null,
    activeTab: "Scenarios",
    note: "Scenario text, options and consequences must be pre-written and approved.",
  );
}
