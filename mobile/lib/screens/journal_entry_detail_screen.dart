import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class JournalEntryDetailScreen extends StatelessWidget {
  const JournalEntryDetailScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Journal Entry",
    subtitle: "Review a saved reflection and its date, check-in and label.",
    sections: ["Date/time and entry text.", "User-correctable emotion label.", "Safety status shown carefully and privately.", "Edit or delete controls."],
    buttonLabel: "Back to Journal",
    nextRoute: "/journal",
    image: null,
    activeTab: "Journal",
    note: "Do not display diagnostic labels or imply a user is dangerous.",
  );
}
