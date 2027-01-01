import '../models/boundary_models.dart';

/// Pure conversation engine kept completely separate from UI widgets.
class ConversationEngine {
  ConversationEngine(this.scenario) : _currentNodeId = scenario.startNodeId;

  final Scenario scenario;
  String _currentNodeId;
  final List<String> _pathTaken = [];
  final List<FeedbackInfo> _feedbackLog = [];

  DialogueNode get currentNode => scenario.nodes[_currentNodeId]!;
  List<String> get pathTaken => List.unmodifiable(_pathTaken);
  List<FeedbackInfo> get feedbackLog => List.unmodifiable(_feedbackLog);
  bool get isComplete => currentNode.isEnding;

  DialogueNode selectChoice(ResponseChoice choice) {
    _pathTaken.add(choice.id);
    _feedbackLog.add(choice.feedback);
    _currentNodeId = choice.nextNodeId;
    return currentNode;
  }

  void reset() {
    _currentNodeId = scenario.startNodeId;
    _pathTaken.clear();
    _feedbackLog.clear();
  }

  PracticeSession toSession(String sessionId) {
    return PracticeSession(
      id: sessionId,
      scenarioId: scenario.id,
      pathTaken: pathTaken,
      endingNodeId: _currentNodeId,
      completedAt: DateTime.now(),
    );
  }
}
