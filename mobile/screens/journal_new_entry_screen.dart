import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class JournalNewEntryScreen extends StatelessWidget {
  const JournalNewEntryScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "New Journal Entry",
    subtitle: "Write about what happened and how you experienced it.",
    sections: ["Date and time", "Reflection text area", "Optional emotion label: Anger, Impatience, Stress, Sadness, Anxiety or Other", "Save privately"],
    buttonLabel: "Save Entry",
    nextRoute: "/journal-detail",
    image: null,
    activeTab: "Journal",
    note: "AI may classify emotion and detect safety concerns; it must not reply with advice.",
  );
}
