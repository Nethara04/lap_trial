import 'package:material_ui/material_ui.dart';

import '../models/boundary_models.dart';
import '../services/conversation_engine.dart';
import '../services/reply_feedback_service.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({
    super.key,
    required this.scenario,
    required this.onLeave,
  });

  final Scenario scenario;
  final VoidCallback onLeave;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  late final ConversationEngine _engine;
  final TextEditingController _customReplyController = TextEditingController();
  final List<_ChatMessage> _messages = [];
  FeedbackInfo? _latestFeedback;
  bool _feedbackUncertain = false;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _engine = ConversationEngine(widget.scenario);
    _addNodeMessage(_engine.currentNode);
  }

  @override
  void dispose() {
    _customReplyController.dispose();
    super.dispose();
  }

  void _addNodeMessage(DialogueNode node) {
    _messages.add(_ChatMessage(sender: node.speaker, text: node.text, isUser: false));
  }

  void _pickChoice(ResponseChoice choice) {
    setState(() {
      _messages.add(_ChatMessage(sender: 'You', text: choice.label, isUser: true));
      _latestFeedback = choice.feedback;
      _feedbackUncertain = false;
      final next = _engine.selectChoice(choice);
      _addNodeMessage(next);
    });
  }

  void _sendCustomReply() {
    final text = _customReplyController.text.trim();
    if (text.isEmpty) return;
    final result = ReplyFeedbackService.evaluate(text);
    _customReplyController.clear();
    setState(() {
      _messages.add(_ChatMessage(sender: 'You', text: text, isUser: true));
      _latestFeedback = result.feedback;
      _feedbackUncertain = result.isUncertain;
    });
  }

  void _showHint() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Hint: ${widget.scenario.learningGoal}')),
    );
  }

  void _showSpeechNote() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Optional speech-to-text is off by default. You can always type or tap a choice.',
        ),
      ),
    );
  }

  void _restart() {
    setState(() {
      _engine.reset();
      _messages.clear();
      _latestFeedback = null;
      _feedbackUncertain = false;
      _paused = false;
      _addNodeMessage(_engine.currentNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final currentNode = _engine.currentNode;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.scenario.title),
        actions: [
          IconButton(
            tooltip: 'Show hint',
            icon: const Icon(Icons.lightbulb_outline_rounded),
            onPressed: _showHint,
          ),
          IconButton(
            tooltip: _paused ? 'Resume conversation' : 'Pause conversation',
            icon: Icon(_paused ? Icons.play_arrow_rounded : Icons.pause_rounded),
            onPressed: () => setState(() => _paused = !_paused),
          ),
          IconButton(
            tooltip: 'Repeat scenario',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _restart,
          ),
          IconButton(
            tooltip: 'Choose another scenario',
            icon: const Icon(Icons.close_rounded),
            onPressed: widget.onLeave,
          ),
        ],
      ),
      body: Column(
        children: [
          if (_paused)
            MaterialBanner(
              content: const Text('Conversation paused. Take a breath and resume when ready.'),
              actions: [
                TextButton(
                  onPressed: () => setState(() => _paused = false),
                  child: const Text('Resume'),
                ),
                TextButton(
                  onPressed: widget.onLeave,
                  child: const Text('Save & Leave'),
                ),
              ],
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    constraints: const BoxConstraints(maxWidth: 320),
                    decoration: BoxDecoration(
                      color: msg.isUser ? colors.primaryContainer : colors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(msg.sender, style: theme.textTheme.labelSmall),
                        const SizedBox(height: 4),
                        Text(msg.text, style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          if (_latestFeedback != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.secondaryContainer.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        _feedbackUncertain ? 'Feedback (Uncertain)' : 'Feedback',
                        style: theme.textTheme.labelLarge,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () => setState(() => _latestFeedback = null),
                        child: const Text('Skip'),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() => _latestFeedback = null);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Got it — you know your situation best.')),
                          );
                        },
                        child: const Text('Disagree'),
                      ),
                    ],
                  ),
                  Text('What worked: ${_latestFeedback!.strength}'),
                  Text('Suggestion: ${_latestFeedback!.alternative}'),
                  Text(
                    _latestFeedback!.reflectionTip,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          if (!_paused && currentNode.choices.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Column(
                children: currentNode.choices
                    .map(
                      (choice) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: OutlinedButton(
                          onPressed: () => _pickChoice(choice),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(choice.label),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          if (!_paused)
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Optional speech-to-text (text always available)',
                      icon: const Icon(Icons.mic_none_rounded),
                      onPressed: _showSpeechNote,
                    ),
                    Expanded(
                      child: TextField(
                        controller: _customReplyController,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _sendCustomReply(),
                        decoration: const InputDecoration(
                          hintText: 'Write your own reply...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(14)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      tooltip: 'Send reply',
                      icon: const Icon(Icons.send_rounded),
                      onPressed: _sendCustomReply,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({
    required this.sender,
    required this.text,
    required this.isUser,
  });

  final String sender;
  final String text;
  final bool isUser;
}
