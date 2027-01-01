import '../models/boundary_models.dart';

/// Pure dialogue engine kept completely separate from UI widgets.
/// Validates scenario data, prevents invalid transitions and endless loops,
/// records user choices, and supports different endings, retry, and safe exit.
class ConversationEngine {
  ConversationEngine(this.scenario, {this.maxSteps = 25})
      : assert(scenario.nodes.containsKey(scenario.startNodeId), 'Start node missing from scenario.'),
        _currentNodeId = scenario.startNodeId {
    validateScenario(scenario);
    _visitedNodes.add(_currentNodeId);
  }

  final Scenario scenario;
  final int maxSteps;
  String _currentNodeId;
  final List<String> _pathTaken = [];
  final List<FeedbackInfo> _feedbackLog = [];
  final Set<String> _visitedNodes = {};

  DialogueNode get currentNode => scenario.nodes[_currentNodeId]!;
  List<String> get pathTaken => List.unmodifiable(_pathTaken);
  List<FeedbackInfo> get feedbackLog => List.unmodifiable(_feedbackLog);
  bool get isComplete => currentNode.isEnding || _pathTaken.length >= maxSteps;

  /// Validates that all node references exist and no cycles (endless loops) are present.
  static void validateScenario(Scenario scenario) {
    if (!scenario.nodes.containsKey(scenario.startNodeId)) {
      throw StateError('Scenario "${scenario.id}" is missing startNodeId "${scenario.startNodeId}".');
    }

    for (final node in scenario.nodes.values) {
      for (final choice in node.choices) {
        if (!scenario.nodes.containsKey(choice.nextNodeId)) {
          throw StateError(
            'Scenario "${scenario.id}" node "${node.id}" has choice "${choice.id}" '
            'pointing to missing node "${choice.nextNodeId}".',
          );
        }
      }
    }

    final visiting = <String>{};
    final visited = <String>{};

    void dfs(String nodeId) {
      if (visiting.contains(nodeId)) {
        throw StateError('Scenario "${scenario.id}" contains a loop involving node "$nodeId".');
      }
      if (visited.contains(nodeId)) return;
      visiting.add(nodeId);
      final node = scenario.nodes[nodeId]!;
      for (final choice in node.choices) {
        dfs(choice.nextNodeId);
      }
      visiting.remove(nodeId);
      visited.add(nodeId);
    }

    dfs(scenario.startNodeId);
  }

  DialogueNode selectChoice(ResponseChoice choice) {
    if (isComplete) return currentNode;
    final nextId = choice.nextNodeId;
    if (!scenario.nodes.containsKey(nextId)) {
      throw StateError('Invalid target node "$nextId" for choice "${choice.id}".');
    }
    if (_visitedNodes.contains(nextId)) {
      throw StateError('Loop detected: node "$nextId" was already visited.');
    }

    _pathTaken.add(choice.id);
    _feedbackLog.add(choice.feedback);
    _currentNodeId = nextId;
    _visitedNodes.add(nextId);
    return currentNode;
  }

  void reset() {
    _currentNodeId = scenario.startNodeId;
    _pathTaken.clear();
    _feedbackLog.clear();
    _visitedNodes
      ..clear()
      ..add(_currentNodeId);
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
