import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class AssessmentResultsScreen extends StatelessWidget {
  const AssessmentResultsScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Your Personal Profile",
    subtitle: "Your assessment has identified a ranked set of growth priorities.",
    sections: ["Anger · Priority ranking is calculated from assessment results", "Impatience · Priority ranking is calculated from assessment results", "Stress · Priority ranking is calculated from assessment results", "Anxiety · Priority ranking is calculated from assessment results", "The leading trait and its ranked root-cause issues become the current focus."],
    buttonLabel: "Continue to Dashboard",
    nextRoute: "/dashboard",
    image: "assets/images/growth_illustration.png",
    activeTab: null,
    note: "The order shown here is illustrative only; display real calculated results in the connected app.",
  );
}
