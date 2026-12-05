import 'package:flutter/material.dart';
import '../widgets/form_field_box.dart';
import '../widgets/primary_button.dart';
import '../widgets/uswah_theme.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: UswahColors.cream,
    body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(25, 35, 25, 25), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
      const SizedBox(height: 38),
      Center(child: Text('Welcome Back', style: UswahText.heading(size: 30))),
      const SizedBox(height: 8),
      Center(child: Text('Sign in to continue your journey.', style: UswahText.body(size: 12))),
      const SizedBox(height: 42),
      const FormFieldBox(label: 'Email Address', icon: Icons.mail_outline),
      const FormFieldBox(label: 'Password', icon: Icons.lock_outline, obscure: true),
      Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => Navigator.pushNamed(context, '/forgot-password'), child: const Text('Forgot Password?'))),
      const SizedBox(height: 10),
      PrimaryButton(label: 'Log In', onPressed: () => Navigator.pushNamed(context, '/dashboard')),
      const SizedBox(height: 24),
      Center(child: Text('or continue with', style: UswahText.body(size: 10))),
      const SizedBox(height: 12),
      OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.g_mobiledata), label: const Text('Continue with Google')),
      const SizedBox(height: 8),
      OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.apple), label: const Text('Continue with Apple')),
      Center(child: TextButton(onPressed: () => Navigator.pushNamed(context, '/signup'), child: const Text("Don't have an account? Sign Up"))),
    ]))),
  );
}
