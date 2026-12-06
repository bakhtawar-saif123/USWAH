import 'package:flutter/material.dart';

import '../models/assessment_state.dart';
import '../widgets/uswah_theme.dart';

class AssessmentSupportScreen extends StatelessWidget {
  const AssessmentSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = ModalRoute.of(context)!.settings.arguments as AssessmentState;
    final support = s.support;

    return Scaffold(
      backgroundColor: UswahColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Text(
                'Please reach out for support',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text(
                support?.message ??
                    'Your answers suggest you may need support right now. '
                        'Please talk to someone you trust.',
              ),
              if (support?.contactName != null) ...[
                const SizedBox(height: 24),
                Text(support!.contactName!,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
              if (support?.phone != null) ...[
                const SizedBox(height: 8),
                Text(support!.phone!),
              ],
              const SizedBox(height: 16),
              const Text(
                'If you are in immediate danger, contact your local emergency number.',
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context, '/dashboard', (_) => false),
                child: const Text('Back to dashboard'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}