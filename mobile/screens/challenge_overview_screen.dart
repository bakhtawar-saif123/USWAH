import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class ChallengeOverviewScreen extends StatelessWidget {
  const ChallengeOverviewScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Your 7-Day Practice",
    subtitle: "One manageable action at a time. Progress is supportive, never punitive.",
    sections: ["Day 1 through Day 7 challenge list.", "Only the current challenge is unlocked.", "A completion check-in may appear about 24 hours later.", "Formal journey assessments happen only before Day 1 and after Day 7."],
    buttonLabel: "Start Day 1",
    nextRoute: "/daily-challenge",
    image: "assets/images/growth_illustration.png",
    activeTab: "Journey",
    note: "Daily challenge check-ins are journal measurements, not formal assessments.",
  );
}
