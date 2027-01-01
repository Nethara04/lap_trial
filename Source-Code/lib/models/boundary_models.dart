enum BoundaryCategory {
  sayingNo,
  askingForHelp,
  respondingToPressure,
}

class Scenario {
  const Scenario({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.startNodeId,
    required this.nodes,
    this.difficulty = 'Beginner',
    this.learningGoal = 'Express your boundary clearly and calmly.',
  });

  final String id;
  final String title;
  final BoundaryCategory category;
  final String description;
  final String startNodeId;
  final Map<String, DialogueNode> nodes;
  final String difficulty;
  final String learningGoal;
}

class DialogueNode {
  const DialogueNode({
    required this.id,
    required this.speaker,
    required this.text,
    this.choices = const [],
    this.isEnding = false,
  });

  final String id;
  final String speaker;
  final String text;
  final List<ResponseChoice> choices;
  final bool isEnding;
}

class ResponseChoice {
  const ResponseChoice({
    required this.id,
    required this.label,
    required this.nextNodeId,
    required this.feedback,
    this.toneTag = 'Respectful',
  });

  final String id;
  final String label;
  final String nextNodeId;
  final FeedbackInfo feedback;
  final String toneTag;
}

class FeedbackInfo {
  const FeedbackInfo({
    required this.strength,
    required this.alternative,
    required this.reflectionTip,
  });

  final String strength;
  final String alternative;
  final String reflectionTip;
}

class PracticeSession {
  const PracticeSession({
    required this.id,
    required this.scenarioId,
    required this.pathTaken,
    required this.endingNodeId,
    required this.completedAt,
  });

  final String id;
  final String scenarioId;
  final List<String> pathTaken;
  final String endingNodeId;
  final DateTime completedAt;
}

class UserPreferences {
  const UserPreferences({
    this.darkMode = false,
    this.textScale = 1.0,
    this.speechToTextEnabled = false,
  });

  final bool darkMode;
  final double textScale;
  final bool speechToTextEnabled;

  UserPreferences copyWith({
    bool? darkMode,
    double? textScale,
    bool? speechToTextEnabled,
  }) {
    return UserPreferences(
      darkMode: darkMode ?? this.darkMode,
      textScale: textScale ?? this.textScale,
      speechToTextEnabled: speechToTextEnabled ?? this.speechToTextEnabled,
    );
  }
}
