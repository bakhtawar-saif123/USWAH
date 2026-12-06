class AnswerOption {
  final String id;
  final String text;

  AnswerOption.fromJson(Map<String, dynamic> j)
      : id = j['id'] as String,
        text = j['text'] as String;
}

class Question {
  final String nodeId;
  final String text;
  final List<AnswerOption> options;

  Question.fromJson(Map<String, dynamic> j)
      : nodeId = j['nodeId'] as String,
        text = j['text'] as String,
        options = (j['options'] as List)
            .map((o) => AnswerOption.fromJson(o as Map<String, dynamic>))
            .toList();
}

class Support {
  final String? contactName;
  final String? phone;
  final String? message;

  Support.fromJson(Map<String, dynamic> j)
      : contactName = j['contactName'] as String?,
        phone = j['phone'] as String?,
        message = j['message'] as String?;
}

class AssessmentState {
  final String assessmentId;
  final String state; // question | support_stop | screening_complete
  final Question? question;
  final int answered;
  final int total;
  final bool depressionHigh;
  final Support? support;

  AssessmentState.fromJson(Map<String, dynamic> j)
      : assessmentId = j['assessmentId'] as String,
        state = j['state'] as String,
        question = j['question'] == null
            ? null
            : Question.fromJson(j['question'] as Map<String, dynamic>),
        answered = j['answered'] as int,
        total = j['total'] as int,
        depressionHigh = j['depressionHigh'] as bool,
        support = j['support'] == null
            ? null
            : Support.fromJson(j['support'] as Map<String, dynamic>);
}