import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class JournalHomeScreen extends StatelessWidget {
  const JournalHomeScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "My Journal",
    subtitle: "A private space to record check-ins, experiences and reflections.",
    sections: ["Before-challenge check-ins", "After-challenge check-ins", "Personal reflections", "Recent entries with date and emotion label"],
    buttonLabel: "Write a Journal Entry",
    nextRoute: "/journal-new",
    image: null,
    activeTab: "Journal",
    note: "User-written text needs safety handling before emotion classification.",
  );
}
