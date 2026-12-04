import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class LearnQuranScreen extends StatelessWidget {
  const LearnQuranScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Qur'an Reflection",
    subtitle: "The Qur'anic passage selected for the current approved issue.",
    sections: ["Approved Ayah Arabic text placeholder", "Verified translation placeholder", "Surah and ayah reference placeholder", "Context & reflection: scholar-reviewed explanation placeholder"],
    buttonLabel: "Next: Hadith",
    nextRoute: "/learn-hadith",
    image: "assets/images/quran_rehal.jpg",
    activeTab: "Journey",
    note: "Never insert fabricated or unverified ayah text. Load only approved corpus records.",
  );
}
