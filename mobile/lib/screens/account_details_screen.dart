import 'package:flutter/material.dart';
import '../widgets/feature_page.dart';

class AccountDetailsScreen extends StatelessWidget {
  const AccountDetailsScreen({super.key});
  @override
  Widget build(BuildContext context) => FeaturePage(
    title: "Account Details",
    subtitle: "Review your account information.",
    sections: ["Full Name", "Email Address", "Password and security", "Edit profile controls"],
    buttonLabel: "View Priority List",
    nextRoute: "/priority-list",
    image: null,
    activeTab: null,
    note: "Connect fields to your authentication/account service.",
  );
}
