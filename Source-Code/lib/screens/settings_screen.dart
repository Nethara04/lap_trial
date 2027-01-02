import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onResetProgress,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onResetProgress;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double _textScale = 1.0;
  bool _speechEnabled = false;
  bool _gentleReminders = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings, Privacy & Support')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SwitchListTile(
            title: const Text('Dark theme'),
            subtitle: const Text('Use calm dark colours for low-light reading'),
            value: widget.isDarkMode,
            onChanged: (_) => widget.onToggleTheme(),
          ),
          ListTile(
            title: Text('Text size (${(_textScale * 100).round()}%)'),
            subtitle: Slider(
              min: 0.9,
              max: 1.3,
              divisions: 4,
              value: _textScale,
              onChanged: (v) => setState(() => _textScale = v),
            ),
          ),
          SwitchListTile(
            title: const Text('Optional speech-to-text'),
            subtitle: const Text('Never records in the background. Text is always available.'),
            value: _speechEnabled,
            onChanged: (v) => setState(() => _speechEnabled = v),
          ),
          SwitchListTile(
            title: const Text('Gentle reminders'),
            subtitle: const Text('No streak penalties or guilt-based notifications.'),
            value: _gentleReminders,
            onChanged: (v) => setState(() => _gentleReminders = v),
          ),
          const Divider(height: 28),
          ListTile(
            leading: Icon(Icons.delete_outline, color: colors.error),
            title: const Text('Reset progress & delete local data'),
            subtitle: const Text('Clears saved sessions and reflections stored on this device.'),
            onTap: () {
              widget.onResetProgress();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Local progress cleared.')),
              );
            },
          ),
          const SizedBox(height: 16),
          Card(
            color: colors.secondaryContainer.withValues(alpha: 0.55),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Privacy & Support', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  const Text(
                    'Reflections and transcripts stay private on your device. BoundaryBuddy is a learning tool—not therapy. '
                    'If a situation feels threatening or unsafe, please reach out to a trusted person or local support service.',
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
