import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class SeerahCategoryScreen extends StatelessWidget {
  const SeerahCategoryScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Explore Stories",
    subtitle: "Browse approved stories by category and relevant tags.",
    sections: ["Family & Relationships · approved cases", "Crisis & Difficult Times · approved cases", "Conflicts & Interpersonal Relations · approved cases", "Character & Compassion · approved cases"],
    buttonLabel: "Open a Story",
    nextRoute: "/seerah-story",
    image: "assets/images/seerah_mosque.jpg",
    activeTab: "Seerah",
    note: "Replace with records from the approved Seerah corpus.",
  );
}
