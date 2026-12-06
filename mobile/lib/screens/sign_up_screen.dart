import 'package:flutter/material.dart';
import '../widgets/form_field_box.dart';
import '../widgets/primary_button.dart';
import '../widgets/uswah_theme.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: UswahColors.cream,
    body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(25, 22, 25, 25), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
      const SizedBox(height: 24),
      Text('Create Your Account', style: UswahText.heading(size: 28)),
      const SizedBox(height: 8),
      Text('Join Uswah and start your journey towards a better you.', style: UswahText.body(size: 12)),
      const SizedBox(height: 28),
      const FormFieldBox(label: 'Full Name', icon: Icons.person_outline),
      const FormFieldBox(label: 'Email Address', icon: Icons.mail_outline),
      const FormFieldBox(label: 'Password', icon: Icons.lock_outline, obscure: true),
      const SizedBox(height: 12),
      PrimaryButton(label: 'Sign Up', onPressed: () => Navigator.pushNamed(context, '/assessment-intro')),
      const SizedBox(height: 20),
      Center(child: Text('or continue with', style: UswahText.body(size: 10))),
      const SizedBox(height: 14),
      OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.g_mobiledata), label: const Text('Continue with Google')),
      const SizedBox(height: 8),
      OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.apple), label: const Text('Continue with Apple')),
      const SizedBox(height: 16),
      Center(child: TextButton(onPressed: () => Navigator.pushNamed(context, '/login'), child: const Text('Already have an account? Log In'))),
    ]))),
  );
}
