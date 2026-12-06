import 'package:flutter/material.dart';

import '../models/assessment_state.dart';
import '../services/api_client.dart';
import '../services/assessment_router.dart';
import '../services/assessment_service.dart';
import '../widgets/uswah_theme.dart';

class AssessmentQuestionScreen extends StatefulWidget {
  const AssessmentQuestionScreen({super.key});

  @override
  State<AssessmentQuestionScreen> createState() => _AssessmentQuestionScreenState();
}

class _AssessmentQuestionScreenState extends State<AssessmentQuestionScreen> {
  bool _busy = false;

  Future<void> _answer(AssessmentState s, AnswerOption option) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final next = await AssessmentService.answer(
        assessmentId: s.assessmentId,
        nodeId: s.question!.nodeId,
        optionId: option.id,
      );
      if (!mounted) return;
      openAssessmentState(context, next);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.code == 'assessment_closed' ||
          e.code == 'not_current_question' ||
          e.code == 'already_answered') {
        await _resync();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Reloads where the user really is after the server disagreed with the screen.
  Future<void> _resync() async {
    try {
      final state = await AssessmentService.current();
      if (mounted) openAssessmentState(context, state);
    } on ApiException catch (e) {
      if (e.status == 404) {
        final state = await AssessmentService.start();
        if (mounted) openAssessmentState(context, state);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ModalRoute.of(context)!.settings.arguments as AssessmentState;
    final q = s.question!;
    final progress = s.total == 0 ? 0.0 : s.answered / s.total;

    return Scaffold(
      backgroundColor: UswahColors.cream,
      appBar: AppBar(
        backgroundColor: UswahColors.cream,
        elevation: 0,
        title: Text('Question ${s.answered + 1} of ${s.total}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 28),
            Text(q.text, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 24),
            for (final option in q.options) ...[
              OutlinedButton(
                onPressed: _busy ? null : () => _answer(s, option),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(option.text, textAlign: TextAlign.center),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}