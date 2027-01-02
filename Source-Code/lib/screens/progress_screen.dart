import 'package:material_ui/material_ui.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    this.completedCount = 0,
    this.recentNotes = const [],
  });

  final int completedCount;
  final List<String> recentNotes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Progress & Custom Practice')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('This Week', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text('Sessions completed: $completedCount'),
                  const SizedBox(height: 4),
                  Text(
                    'Practice counts are saved locally on your device. They track effort, not real-life perfection.',
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Commonly Practised Skills', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      Chip(label: Text('Saying No')),
                      Chip(label: Text('Asking for Help')),
                      Chip(label: Text('Responding Calmly')),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Create a Practice Session', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  const Text(
                    'Start from an approved local template using fictional names (Alex, Sam, Maya). '
                    'You can preview and edit your draft before practising.',
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Template ready: Work / Saying No / Beginner (fictional name: Alex).'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Preview Local Template'),
                  ),
                ],
              ),
            ),
          ),
          if (recentNotes.isNotEmpty) ...[
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Saved Reflections', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    ...recentNotes.map((note) => Text('• $note')),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
