import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class PriorityListScreen extends StatelessWidget {
  const PriorityListScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "My Priority List",
    subtitle: "Your priorities are ranked from assessment results and updated as you progress.",
    sections: ["Anger · dynamically ranked", "Impatience · dynamically ranked", "Stress · dynamically ranked", "Anxiety · dynamically ranked", "Within the active trait, show its four ranked root-cause sub-issues."],
    buttonLabel: "Back to Dashboard",
    nextRoute: "/dashboard",
    image: null,
    activeTab: null,
    note: "Priority order and sub-issue rankings must come from the assessment engine.",
  );
}
