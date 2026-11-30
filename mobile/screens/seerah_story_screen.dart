import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class SeerahStoryScreen extends StatelessWidget {
  const SeerahStoryScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Seerah Story",
    subtitle: "A verified event summary and its modern behavioral lesson.",
    sections: ["Story summary placeholder", "Verified references placeholder (e.g. collection/source and exact location)", "Modern Behavioral Translation", "Related trait tags"],
    buttonLabel: "Back to Explorer",
    nextRoute: "/seerah",
    image: "assets/images/seerah_mosque.jpg",
    activeTab: "Seerah",
    note: "No fabricated events or references. Do not depict the Prophet ﷺ.",
  );
}
