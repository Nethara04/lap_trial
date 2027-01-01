import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onStartPractice,
    required this.onToggleTheme,
    this.isDarkMode = false,
  });

  final VoidCallback onStartPractice;
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('BoundaryBuddy'),
        actions: [
          IconButton(
            tooltip: isDarkMode ? 'Switch to light theme' : 'Switch to dark theme',
            icon: Icon(isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Practice respectful boundaries at your own pace',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            'No sign-in needed. Pick a everyday situation, try a response, and get calm, supportive feedback.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Semantics(
            button: true,
            label: 'Start Practice session',
            child: FilledButton.icon(
              onPressed: onStartPractice,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Start Practice'),
            ),
          ),
          const SizedBox(height: 28),
          Text('Scenario Categories', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _CategoryChip(icon: Icons.front_hand_outlined, label: 'Saying No'),
              _CategoryChip(icon: Icons.support_outlined, label: 'Asking for Help'),
              _CategoryChip(icon: Icons.shield_outlined, label: 'Handling Pressure'),
            ],
          ),
          const SizedBox(height: 28),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.trending_up_rounded, color: colors.primary),
                      const SizedBox(width: 8),
                      Text('Your Progress', style: theme.textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '0 of 3 starter scenarios completed',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 10),
                  const LinearProgressIndicator(value: 0.0, minHeight: 8),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.history_rounded, color: colors.primary),
                      const SizedBox(width: 8),
                      Text('Recent Sessions', style: theme.textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your completed practice conversations will appear here so you can replay them anytime.',
                    style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: colors.secondaryContainer.withValues(alpha: 0.55),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.psychology_outlined, color: colors.onSecondaryContainer),
                      const SizedBox(width: 8),
                      Text(
                        'What is assertive communication?',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colors.onSecondaryContainer,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Being assertive means expressing your needs and limits clearly and calmly, while still respecting the other person. It is not rude or passive—it helps both sides know where things stand.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSecondaryContainer,
                    ),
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

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Category: $label',
      child: Chip(
        avatar: Icon(icon, size: 18),
        label: Text(label),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      ),
    );
  }
}
