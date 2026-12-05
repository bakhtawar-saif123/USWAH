import 'package:flutter/material.dart';
import '../widgets/form_field_box.dart';
import '../widgets/primary_button.dart';
import '../widgets/uswah_theme.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: UswahColors.cream,
    body: SafeArea(child: Padding(padding: const EdgeInsets.all(25), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
      const SizedBox(height: 55),
      Center(child: Icon(Icons.mark_email_read_outlined, size: 92, color: UswahColors.green)),
      const SizedBox(height: 25),
      Center(child: Text('Forgot Password?', style: UswahText.heading(size: 29))),
      const SizedBox(height: 12),
      Text("Enter your email address and we'll send you instructions to reset your password.",
        textAlign: TextAlign.center, style: UswahText.body(size: 13)),
      const SizedBox(height: 32),
      const FormFieldBox(label: 'Email Address', icon: Icons.mail_outline),
      const SizedBox(height: 12),
      PrimaryButton(label: 'Send Reset Link', onPressed: () => Navigator.pop(context)),
    ]))),
  );
}
