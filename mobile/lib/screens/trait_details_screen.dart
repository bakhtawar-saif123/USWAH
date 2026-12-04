import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class TraitDetailsScreen extends StatelessWidget {
  const TraitDetailsScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Your Current Focus",
    subtitle: "Understand the trait and the root cause identified by your assessment.",
    sections: ["Trait overview: show the active trait.", "Current root cause: show the top-ranked sub-issue identified by assessment.", "Other ranked issues remain in the priority queue and are addressed one at a time.", "Do not provide a manual sub-issue picker."],
    buttonLabel: "Start Learning",
    nextRoute: "/learn-quran",
    image: "assets/images/journey_landscape.jpg",
    activeTab: "Journey",
    note: "Trait/sub-issue labels come from lib/data/app_content.dart.",
  );
}
