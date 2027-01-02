import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/boundary_models.dart';
import 'package:my_app/services/conversation_engine.dart';
import 'package:my_app/services/reply_feedback_service.dart';
import 'package:my_app/services/scenario_repository.dart';

void main() {
  group('Scenario validation & conversation flow', () {
    test('all starter scenarios are valid and loop-free', () {
      for (final scenario in ScenarioRepository.starterScenarios) {
        expect(() => ConversationEngine.validateScenario(scenario), returnsNormally);
      }
    });

    test('stepping through choices reaches an ending and supports replay', () {
      final scenario = ScenarioRepository.starterScenarios.first;
      final engine = ConversationEngine(scenario);

      expect(engine.isComplete, isFalse);
      final firstChoice = engine.currentNode.choices.first;
      engine.selectChoice(firstChoice);

      expect(engine.isComplete, isTrue);
      expect(engine.pathTaken, [firstChoice.id]);

      engine.reset();
      expect(engine.isComplete, isFalse);
      expect(engine.pathTaken, isEmpty);
    });

    test('detects invalid node references', () {
      const brokenScenario = Scenario(
        id: 'broken',
        title: 'Broken',
        category: BoundaryCategory.sayingNo,
        description: 'Invalid target test',
        startNodeId: 'n1',
        nodes: {
          'n1': DialogueNode(
            id: 'n1',
            speaker: 'A',
            text: 'Hi',
            choices: [
              ResponseChoice(
                id: 'c1',
                label: 'Go',
                nextNodeId: 'missing',
                feedback: FeedbackInfo(strength: '', alternative: '', reflectionTip: ''),
              ),
            ],
          ),
        },
      );

      expect(() => ConversationEngine.validateScenario(brokenScenario), throwsStateError);
    });
  });

  group('ReplyFeedbackService rules', () {
    test('marks empty or very short replies as uncertain', () {
      final emptyResult = ReplyFeedbackService.evaluate('   ');
      expect(emptyResult.understandable, isFalse);
      expect(emptyResult.isUncertain, isTrue);

      final shortResult = ReplyFeedbackService.evaluate('ok');
      expect(shortResult.understandable, isFalse);
      expect(shortResult.isUncertain, isTrue);
    });

    test('accepts short direct refusals without apologies', () {
      final result = ReplyFeedbackService.evaluate("No, I can't tonight.");
      expect(result.understandable, isTrue);
      expect(result.direct, isTrue);
      expect(result.respectful, isTrue);
      expect(result.unnecessarilyHarsh, isFalse);
    });

    test('flags unnecessarily harsh wording calmly', () {
      final result = ReplyFeedbackService.evaluate('Shut up and leave me alone');
      expect(result.unnecessarilyHarsh, isTrue);
      expect(result.respectful, isFalse);
    });
  });
}
