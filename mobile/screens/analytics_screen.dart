import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Your Growth Analytics",
    subtitle: "Understand patterns in your journal entries and challenge check-ins.",
    sections: ["Trait/emotion levels over time.", "Before-vs-after challenge comparisons.", "Patterns in journal emotion labels.", "Safety status visualization: neutral wording, green for no concern and red for detected concern."],
    buttonLabel: "Back to Dashboard",
    nextRoute: "/dashboard",
    image: null,
    activeTab: "Analytics",
    note: "Charts are calculated from stored records; no AI-generated graph values.",
  );
}
