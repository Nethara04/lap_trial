import 'package:material_ui/material_ui.dart';

import 'models/boundary_models.dart';
import 'screens/home_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/scenario_list_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  Scenario? _activeScenario;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = _themeMode == ThemeMode.dark;

    if (_activeScenario != null) {
      return MaterialApp(
        title: 'BoundaryBuddy',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeMode,
        home: PracticeScreen(
          scenario: _activeScenario!,
          onLeave: () => setState(() => _activeScenario = null),
        ),
      );
    }

    final destinations = <Widget>[
      HomeScreen(
        onStartPractice: () => setState(() => _selectedIndex = 1),
        onToggleTheme: _toggleTheme,
        isDarkMode: isDark,
      ),
      ScenarioListScreen(
        onSelectScenario: (scenario) => setState(() => _activeScenario = scenario),
      ),
      const _ProgressPlaceholder(),
      _SettingsPlaceholder(
        isDarkMode: isDark,
        onToggleTheme: _toggleTheme,
      ),
    ];

    return MaterialApp(
      title: 'BoundaryBuddy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Practice'),
            NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Progress'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      ),
    );
  }
}

class _ProgressPlaceholder extends StatelessWidget {
  const _ProgressPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Complete a practice scenario to see your progress and replay history here.'),
        ),
      ),
    );
  }
}

class _SettingsPlaceholder extends StatelessWidget {
  const _SettingsPlaceholder({
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SwitchListTile(
            title: const Text('Dark theme'),
            subtitle: const Text('Use calm dark colours for low-light reading'),
            value: isDarkMode,
            onChanged: (_) => onToggleTheme(),
          ),
        ],
      ),
    );
  }
}
