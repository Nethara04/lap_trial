import '../models/boundary_models.dart';

class ScenarioRepository {
  static const List<Scenario> starterScenarios = [
    Scenario(
      id: 'saying_no_shift',
      title: 'Declining an Extra Shift',
      category: BoundaryCategory.sayingNo,
      difficulty: 'Beginner',
      description: 'A colleague asks you to take on an extra task when your schedule is already full.',
      learningGoal: 'Say no politely without over-explaining, and handle a follow-up request calmly.',
      startNodeId: 'n1',
      nodes: {
        'n1': DialogueNode(
          id: 'n1',
          speaker: 'Alex (Colleague)',
          text: 'Hey! Could you cover my shift tonight? I really need someone to step in.',
          choices: [
            ResponseChoice(
              id: 'c1_clear',
              label: 'I can’t tonight, but I hope you find someone.',
              nextNodeId: 'n2_respect',
              toneTag: 'Clear & kind',
              feedback: FeedbackInfo(
                strength: 'You gave a direct, respectful "no" without making excuses.',
                alternative: 'If you want to offer later help: "I can’t tonight, though I could swap next week."',
                reflectionTip: 'A simple, honest refusal is enough.',
              ),
            ),
            ResponseChoice(
              id: 'c1_soft',
              label: 'I’m really sorry, I have a lot going on… maybe later?',
              nextNodeId: 'n2_push',
              toneTag: 'Uncertain',
              feedback: FeedbackInfo(
                strength: 'You cared about your colleague’s situation.',
                alternative: 'Try: "I already have plans tonight, so I’m not able to cover."',
                reflectionTip: 'Leaving the door open with "maybe" can invite more pressure.',
              ),
            ),
          ],
        ),
        'n2_respect': DialogueNode(
          id: 'n2_respect',
          speaker: 'Alex (Colleague)',
          text: 'Okay, I understand. Thanks for letting me know straight away.',
          isEnding: true,
        ),
        'n2_push': DialogueNode(
          id: 'n2_push',
          speaker: 'Alex (Colleague)',
          text: 'Even just for the first two hours? That would help me out a lot.',
          choices: [
            ResponseChoice(
              id: 'c2_hold',
              label: 'I still can’t tonight—my evening is fully booked.',
              nextNodeId: 'n3_calm_end',
              toneTag: 'Steady boundary',
              feedback: FeedbackInfo(
                strength: 'You recovered smoothly and restated your boundary clearly.',
                alternative: 'Adding a brief wish helps: "Good luck finding coverage!"',
                reflectionTip: 'Calm repetition keeps things respectful and clear.',
              ),
            ),
            ResponseChoice(
              id: 'c2_give_in',
              label: 'Fine, I guess I can squeeze in two hours.',
              nextNodeId: 'n3_stretched_end',
              toneTag: 'Over-extended',
              feedback: FeedbackInfo(
                strength: 'You tried to be helpful and avoid tension.',
                alternative: 'Next time try: "I really need to stick to my plans tonight."',
                reflectionTip: 'Notice how saying yes reluctantly can lead to burnout.',
              ),
            ),
          ],
        ),
        'n3_calm_end': DialogueNode(
          id: 'n3_calm_end',
          speaker: 'Alex (Colleague)',
          text: 'Got it, I’ll ask someone else. Have a good evening.',
          isEnding: true,
        ),
        'n3_stretched_end': DialogueNode(
          id: 'n3_stretched_end',
          speaker: 'Alex (Colleague)',
          text: 'Thanks, I appreciate it. See you tonight then.',
          isEnding: true,
        ),
      },
    ),
    Scenario(
      id: 'asking_help_project',
      title: 'Asking for Help on a Deadline',
      category: BoundaryCategory.askingForHelp,
      difficulty: 'Beginner',
      description: 'You are stuck on an assignment and want to ask a teacher or teammate for support.',
      learningGoal: 'Ask clearly for specific help without feeling guilty.',
      startNodeId: 'n1',
      nodes: {
        'n1': DialogueNode(
          id: 'n1',
          speaker: 'Maya (Teacher)',
          text: 'How is your part of the project coming along?',
          choices: [
            ResponseChoice(
              id: 'c1_specific',
              label: 'I’m stuck on the summary section—could we review it for 10 minutes?',
              nextNodeId: 'n2_support',
              toneTag: 'Direct & specific',
              feedback: FeedbackInfo(
                strength: 'You named what you needed and made a realistic, specific request.',
                alternative: 'You could also suggest a time: "Could we look at it after class?"',
                reflectionTip: 'Specific requests are much easier for others to say yes to.',
              ),
            ),
            ResponseChoice(
              id: 'c1_avoid',
              label: 'It’s fine, I’ll figure it out somehow on my own.',
              nextNodeId: 'n2_checkin',
              toneTag: 'Avoiding help',
              feedback: FeedbackInfo(
                strength: 'You showed independence and care for your work.',
                alternative: 'Try: "I’m running behind—could you point me to an example?"',
                reflectionTip: 'Asking early gives others room to support you.',
              ),
            ),
          ],
        ),
        'n2_support': DialogueNode(
          id: 'n2_support',
          speaker: 'Maya (Teacher)',
          text: 'Of course, glad you asked early. Let’s go through it together.',
          isEnding: true,
        ),
        'n2_checkin': DialogueNode(
          id: 'n2_checkin',
          speaker: 'Maya (Teacher)',
          text: 'If you get stuck, you can always ask before the deadline.',
          choices: [
            ResponseChoice(
              id: 'c2_accept',
              label: 'Actually, I could use help checking my outline. Do you have a moment?',
              nextNodeId: 'n2_support',
              toneTag: 'Open to support',
              feedback: FeedbackInfo(
                strength: 'You spoke up when the door was open.',
                alternative: 'Keep practicing asking on the first turn too!',
                reflectionTip: 'Most people appreciate honest check-ins.',
              ),
            ),
            ResponseChoice(
              id: 'c2_delay',
              label: 'Thanks, I’ll email you if I still need help later.',
              nextNodeId: 'n3_later_end',
              toneTag: 'Independent',
              feedback: FeedbackInfo(
                strength: 'You acknowledged the offer respectfully.',
                alternative: 'Setting a reminder to reach out helps avoid last-minute stress.',
                reflectionTip: 'Try asking earlier next time if the task feels heavy.',
              ),
            ),
          ],
        ),
        'n3_later_end': DialogueNode(
          id: 'n3_later_end',
          speaker: 'Maya (Teacher)',
          text: 'Sounds good. Reach out anytime before Friday.',
          isEnding: true,
        ),
      },
    ),
    Scenario(
      id: 'pressure_friend_outing',
      title: 'Responding to Repeated Pressure',
      category: BoundaryCategory.respondingToPressure,
      difficulty: 'Intermediate',
      description: 'A friend keeps urging you to stay out late even though you already said you need rest.',
      learningGoal: 'Hold your boundary calmly through repeated pushback.',
      startNodeId: 'n1',
      nodes: {
        'n1': DialogueNode(
          id: 'n1',
          speaker: 'Sam (Friend)',
          text: 'Come on, just stay another hour! You always leave early.',
          choices: [
            ResponseChoice(
              id: 'c1_calm',
              label: 'I’ve had a great time, and I’m still heading home now to rest.',
              nextNodeId: 'n2_push_again',
              toneTag: 'Calm & firm',
              feedback: FeedbackInfo(
                strength: 'You acknowledged the friendship while keeping your boundary steady.',
                alternative: 'You can keep it even shorter: "Thanks for inviting me, I’m heading out now."',
                reflectionTip: 'Calm statements reduce the chance of an argument.',
              ),
            ),
            ResponseChoice(
              id: 'c1_reactive',
              label: 'Stop pressuring me! Fine, I’ll stay if it stops the nagging.',
              nextNodeId: 'n2_tense_end',
              toneTag: 'Reactive',
              feedback: FeedbackInfo(
                strength: 'You noticed that you were feeling pressured.',
                alternative: 'Try: "I want to stay in a good mood, so I’m going to call it a night."',
                reflectionTip: 'Taking one breath before replying keeps your tone steady.',
              ),
            ),
          ],
        ),
        'n2_push_again': DialogueNode(
          id: 'n2_push_again',
          speaker: 'Sam (Friend)',
          text: 'Just one more song, really! It won’t take long.',
          choices: [
            ResponseChoice(
              id: 'c2_repeat',
              label: 'I hear you, and I’m heading home now. Text me tomorrow!',
              nextNodeId: 'n3_respect_end',
              toneTag: 'Broken-record calm',
              feedback: FeedbackInfo(
                strength: 'You held your boundary a second time without escalating.',
                alternative: 'Walking toward your ride reinforces your words.',
                reflectionTip: 'Repeating your boundary calmly shows you mean it.',
              ),
            ),
            ResponseChoice(
              id: 'c2_compromise',
              label: 'Okay, five minutes max, then I’m definitely leaving.',
              nextNodeId: 'n3_boundary_shift',
              toneTag: 'Flexible boundary',
              feedback: FeedbackInfo(
                strength: 'You set a clear time limit for your compromise.',
                alternative: 'If you really need rest, sticking to your first "no" is also great.',
                reflectionTip: 'Check in with yourself: did this compromise feel good to you?',
              ),
            ),
          ],
        ),
        'n2_tense_end': DialogueNode(
          id: 'n2_tense_end',
          speaker: 'Sam (Friend)',
          text: 'Whoa, okay, I didn’t mean to push you that hard.',
          isEnding: true,
        ),
        'n3_respect_end': DialogueNode(
          id: 'n3_respect_end',
          speaker: 'Sam (Friend)',
          text: 'Alright, fair enough. Get home safe and talk tomorrow!',
          isEnding: true,
        ),
        'n3_boundary_shift': DialogueNode(
          id: 'n3_boundary_shift',
          speaker: 'Sam (Friend)',
          text: 'Deal—five minutes and then you head out.',
          isEnding: true,
        ),
      },
    ),
  ];
}
