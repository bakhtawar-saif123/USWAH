import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class ChallengeCheckinScreen extends StatelessWidget {
  const ChallengeCheckinScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "How Did It Go?",
    subtitle: "Record a brief check-in about today's practice.",
    sections: ["Did you complete today's challenge?", "Before / after measurement uses the same trait-specific question.", "Optional reflection note."],
    buttonLabel: "Continue",
    nextRoute: "/challenge-overview",
    image: null,
    activeTab: "Journey",
    note: "This is a journal check-in, not a formal assessment.",
  );
}
