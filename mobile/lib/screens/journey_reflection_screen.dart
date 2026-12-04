import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class JourneyReflectionScreen extends StatelessWidget {
  const JourneyReflectionScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Pause & Reflect",
    subtitle: "Connect what you learned with a real situation in your own life.",
    sections: ["What stood out to you in this lesson?", "What is one response you would like to practice?", "Optional private reflection text area."],
    buttonLabel: "Begin 7-Day Challenge",
    nextRoute: "/challenge-overview",
    image: null,
    activeTab: "Journey",
    note: "Reflection is stored in the user's journal after privacy and safety handling.",
  );
}
