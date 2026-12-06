import 'package:flutter/material.dart';

import '../models/assessment_state.dart';

/// The one place that decides which assessment screen to show.
void openAssessmentState(BuildContext context, AssessmentState s) {
  switch (s.state) {
    case 'question':
      Navigator.pushReplacementNamed(context, '/assessment-screening',
          arguments: s);
    case 'support_stop':
      Navigator.pushReplacementNamed(context, '/assessment-support',
          arguments: s);
    case 'screening_complete':
      // The adaptive part is not built on the backend yet.
      Navigator.pushReplacementNamed(context, '/assessment-results',
          arguments: s);
    default:
      throw StateError('Unknown assessment state: ${s.state}');
  }
}