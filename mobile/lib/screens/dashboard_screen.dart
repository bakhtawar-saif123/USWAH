import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Assalamu Alaikum",
    subtitle: "Welcome back. Your growth journey continues one step at a time.",
    sections: ["Your current focus: highest-priority trait and its leading root-cause issue.", "Journey progress: show the current day and completion status.", "Your Growth Areas: Anger · Impatience · Stress · Anxiety", "Settings: account details and your full priority list."],
    buttonLabel: "Open My Journey",
    nextRoute: "/journey",
    image: null,
    activeTab: "Journey",
    note: "The dashboard focus must be dynamic from the user's assessment results.",
  );
}
