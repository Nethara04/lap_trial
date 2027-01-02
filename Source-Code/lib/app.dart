import 'package:material_ui/material_ui.dart';

import 'models/boundary_models.dart';
import 'screens/home_screen.dart';
import 'screens/phrase_library_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/scenario_list_screen.dart';
import 'screens/settings_screen.dart';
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
  int _completedCount = 0;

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
      const PhraseLibraryScreen(),
      ProgressScreen(completedCount: _completedCount),
      SettingsScreen(
        isDarkMode: isDark,
        onToggleTheme: _toggleTheme,
        onResetProgress: () => setState(() => _completedCount = 0),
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
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Phrases'),
            NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Progress'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      ),
    );
  }
}
