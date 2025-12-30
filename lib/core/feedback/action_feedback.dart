enum FeedbackTone { neutral, positive, encouraging }

class ActionFeedback {
  final String title;
  final String message;
  final FeedbackTone tone;

  const ActionFeedback({
    required this.title,
    required this.message,
    required this.tone,
  });
}
