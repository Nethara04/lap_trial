import '../models/boundary_models.dart';

class ReplyFeedbackResult {
  const ReplyFeedbackResult({
    required this.feedback,
    required this.understandable,
    required this.direct,
    required this.respectful,
    required this.unnecessarilyHarsh,
    this.isUncertain = false,
  });

  final FeedbackInfo feedback;
  final bool understandable;
  final bool direct;
  final bool respectful;
  final bool unnecessarilyHarsh;
  final bool isUncertain;
}

/// Rule-based wording helper using clear keyword and pattern checks.
/// Never guesses emotions or personality, and accepts short refusals without apologies.
class ReplyFeedbackService {
  static final _harshWords = RegExp(
    r'\b(shut up|stupid|idiot|hate you|leave me alone|go away|whatever|dumb|annoying)\b',
    caseSensitive: false,
  );
  static final _directRefusal = RegExp(
    r'\b(no|can\x27t|cannot|not able|won\x27t|i need|i am leaving|heading home|busy|unavailable)\b',
    caseSensitive: false,
  );
  static final _helpRequest = RegExp(
    r'\b(help|stuck|review|support|explain|clarify|could you|can we|question)\b',
    caseSensitive: false,
  );
  static final _overApology = RegExp(
    r'\b(so sorry|really sorry|i guess maybe|maybe later if you want)\b',
    caseSensitive: false,
  );

  static ReplyFeedbackResult evaluate(String rawText) {
    final text = rawText.trim();
    final words = text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

    if (text.isEmpty || words.length < 2) {
      return const ReplyFeedbackResult(
        understandable: false,
        direct: false,
        respectful: true,
        unnecessarilyHarsh: false,
        isUncertain: true,
        feedback: FeedbackInfo(
          strength: 'You started putting a response into words.',
          alternative: 'Try adding a few more words, like "No, I can’t tonight." or "Could you help me with this?"',
          reflectionTip: 'Uncertain feedback: this reply is too short for the pattern rules to assess clearly.',
        ),
      );
    }

    final isHarsh = _harshWords.hasMatch(text);
    final isDirect = _directRefusal.hasMatch(text) || _helpRequest.hasMatch(text);
    final hasOverApology = _overApology.hasMatch(text);

    if (isHarsh) {
      return const ReplyFeedbackResult(
        understandable: true,
        direct: true,
        respectful: false,
        unnecessarilyHarsh: true,
        feedback: FeedbackInfo(
          strength: 'Your message clearly signals a limit.',
          alternative: 'Try keeping it firm and calm without harsh wording, e.g., "I’m not able to do that right now."',
          reflectionTip: 'Calm, direct phrasing protects your boundary without escalating tension.',
        ),
      );
    }

    if (hasOverApology) {
      return const ReplyFeedbackResult(
        understandable: true,
        direct: false,
        respectful: true,
        unnecessarilyHarsh: false,
        feedback: FeedbackInfo(
          strength: 'Your wording is polite and considerate.',
          alternative: 'Short refusals without apologies work too: "I can’t tonight, thanks for asking."',
          reflectionTip: 'You do not need to over-apologize to keep a boundary respectful.',
        ),
      );
    }

    if (isDirect) {
      return const ReplyFeedbackResult(
        understandable: true,
        direct: true,
        respectful: true,
        unnecessarilyHarsh: false,
        feedback: FeedbackInfo(
          strength: 'Your reply is understandable, direct, and respectful.',
          alternative: 'If someone pushes back, you can repeat the core point calmly.',
          reflectionTip: 'Clear, short boundaries—with or without an apology—are completely valid.',
        ),
      );
    }

    return const ReplyFeedbackResult(
      understandable: true,
      direct: false,
      respectful: true,
      unnecessarilyHarsh: false,
      isUncertain: true,
      feedback: FeedbackInfo(
        strength: 'Your reply is respectful and readable.',
        alternative: 'To make your boundary clearer, try naming what you can or cannot do directly.',
        reflectionTip: 'Uncertain feedback: no clear refusal or help-request pattern matched, so please judge what fits best.',
      ),
    );
  }
}
