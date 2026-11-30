import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Settings",
    subtitle: "Manage your account and review your personal priorities.",
    sections: ["Account Details", "Priority List", "Privacy and app preferences", "Help and support"],
    buttonLabel: "Account Details",
    nextRoute: "/account-details",
    image: null,
    activeTab: null,
    note: "Settings contains account details and the user's priority list.",
  );
}
