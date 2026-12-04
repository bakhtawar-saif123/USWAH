import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class DailyChallengeScreen extends StatelessWidget {
  const DailyChallengeScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Today's Challenge",
    subtitle: "A practical action for today's focus issue.",
    sections: ["Challenge title and instructions loaded from approved challenge content.", "Why this practice matters.", "Mark the challenge complete when you have tried it."],
    buttonLabel: "Record Check-in",
    nextRoute: "/challenge-checkin",
    image: null,
    activeTab: "Journey",
    note: "Challenge text must be team-authored and approved; no generated challenge copy.",
  );
}
