import '../models/boundary_models.dart';

class ScenarioRepository {
  static const List<Scenario> starterScenarios = [
    Scenario(
      id: 'saying_no_shift',
      title: 'Declining an Extra Shift',
      category: BoundaryCategory.sayingNo,
      difficulty: 'Beginner',
      description: 'A coworker asks you to cover a late shift when you already have plans.',
      learningGoal: 'Say no politely without over-explaining or apologizing too much.',
      startNodeId: 'n1',
      nodes: {
        'n1': DialogueNode(
          id: 'n1',
          speaker: 'Alex (Coworker)',
          text: 'Hey! Could you cover my shift tonight? I really need someone to step in.',
          choices: [
            ResponseChoice(
              id: 'c1',
              label: 'I can’t tonight, but I hope you find someone.',
              nextNodeId: 'n2',
              toneTag: 'Clear & kind',
              feedback: FeedbackInfo(
                strength: 'You gave a direct, respectful "no" without making excuses.',
                alternative: 'If you want to offer help later: "I can’t tonight, though I could swap next week."',
                reflectionTip: 'A simple, honest refusal is enough.',
              ),
            ),
            ResponseChoice(
              id: 'c2',
              label: 'I’m really sorry, I guess I could try to cancel my plans…',
              nextNodeId: 'n2',
              toneTag: 'Over-accommodating',
              feedback: FeedbackInfo(
                strength: 'You cared about your coworker’s situation.',
                alternative: 'Try: "I already have plans tonight, so I’m not able to cover."',
                reflectionTip: 'Notice how apologizing repeatedly can invite more pressure.',
              ),
            ),
          ],
        ),
        'n2': DialogueNode(
          id: 'n2',
          speaker: 'Alex (Coworker)',
          text: 'Oh okay, I understand. Thanks for letting me know quickly.',
          isEnding: true,
        ),
      },
    ),
    Scenario(
      id: 'asking_help_project',
      title: 'Asking for Help on a Deadline',
      category: BoundaryCategory.askingForHelp,
      difficulty: 'Beginner',
      description: 'You are falling behind on a group task and need support before the deadline.',
      learningGoal: 'Ask clearly for specific help without feeling guilty.',
      startNodeId: 'n1',
      nodes: {
        'n1': DialogueNode(
          id: 'n1',
          speaker: 'Maya (Teammate)',
          text: 'How is your part of the presentation coming along?',
          choices: [
            ResponseChoice(
              id: 'c1',
              label: 'I’m stuck on the charts—could you review them with me for 15 minutes?',
              nextNodeId: 'n2',
              toneTag: 'Direct & specific',
              feedback: FeedbackInfo(
                strength: 'You named what you needed and made a realistic, specific request.',
                alternative: 'You could also suggest a time: "Could we look at it after lunch?"',
                reflectionTip: 'Specific requests are much easier for others to say yes to.',
              ),
            ),
            ResponseChoice(
              id: 'c2',
              label: 'It’s fine, I’ll just stay up all night and finish it somehow.',
              nextNodeId: 'n2',
              toneTag: 'Avoiding help',
              feedback: FeedbackInfo(
                strength: 'You showed strong commitment to the team.',
                alternative: 'Try: "I’m running behind—can we split the last two slides?"',
                reflectionTip: 'Asking early gives your team room to support you.',
              ),
            ),
          ],
        ),
        'n2': DialogueNode(
          id: 'n2',
          speaker: 'Maya (Teammate)',
          text: 'Sure, glad you spoke up early. Let’s walk through it together!',
          isEnding: true,
        ),
      },
    ),
    Scenario(
      id: 'pressure_friend_outing',
      title: 'Handling Pushback from a Friend',
      category: BoundaryCategory.respondingToPressure,
      difficulty: 'Intermediate',
      description: 'A friend keeps pushing you to stay out late even though you said you need rest.',
      learningGoal: 'Hold your boundary calmly when someone tries to persuade you.',
      startNodeId: 'n1',
      nodes: {
        'n1': DialogueNode(
          id: 'n1',
          speaker: 'Sam (Friend)',
          text: 'Come on, just stay another hour! You always leave early.',
          choices: [
            ResponseChoice(
              id: 'c1',
              label: 'I’ve had a great time, and I’m still heading home now to rest.',
              nextNodeId: 'n2',
              toneTag: 'Calm & firm',
              feedback: FeedbackInfo(
                strength: 'You acknowledged the friendship while keeping your boundary steady.',
                alternative: 'If pushed again, repeat briefly: "I hear you, and I’m heading out now."',
                reflectionTip: 'Calm repetition often works better than arguing.',
              ),
            ),
            ResponseChoice(
              id: 'c2',
              label: 'Stop pressuring me! Fine, I’ll stay if it stops the nagging.',
              nextNodeId: 'n2',
              toneTag: 'Reactive',
              feedback: FeedbackInfo(
                strength: 'You recognized that you were feeling pressured.',
                alternative: 'Try: "I want to stay in a good mood, so I’m going to call it a night now."',
                reflectionTip: 'Pausing for one breath helps keep your tone steady.',
              ),
            ),
          ],
        ),
        'n2': DialogueNode(
          id: 'n2',
          speaker: 'Sam (Friend)',
          text: 'Alright, fair enough. Get home safe and text me tomorrow.',
          isEnding: true,
        ),
      },
    ),
  ];
}
