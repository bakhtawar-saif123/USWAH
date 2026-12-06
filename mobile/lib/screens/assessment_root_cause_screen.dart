import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class AssessmentRootCauseScreen extends StatelessWidget {
  const AssessmentRootCauseScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Understanding the Root Cause",
    subtitle: "A few focused questions help identify the main trigger behind the highest-priority trait.",
    sections: ["Questions map to the four approved sub-issues for the active trait.", "Optional short text answer can be classified into one of the fixed labels.", "The system may show its finding for user confirmation; the user does not browse and choose a sub-issue."],
    buttonLabel: "See My Results",
    nextRoute: "/assessment-results",
    image: null,
    activeTab: null,
    note: "AI must only classify into approved labels and must not invent questions or diagnoses.",
  );
}
