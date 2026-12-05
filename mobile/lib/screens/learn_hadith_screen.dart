import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class LearnHadithScreen extends StatelessWidget {
  const LearnHadithScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Hadith Reflection",
    subtitle: "An authentic Hadith linked to the current issue.",
    sections: ["Verified Hadith text placeholder", "Collection and exact reference placeholder", "Authenticity grading placeholder where applicable", "Reflection: approved explanation placeholder"],
    buttonLabel: "Next: Seerah",
    nextRoute: "/learn-seerah",
    image: "assets/images/quran_rehal.jpg",
    activeTab: "Journey",
    note: "Never invent Hadith wording, source, number or grading.",
  );
}
