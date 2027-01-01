import 'package:material_ui/material_ui.dart';

import '../models/boundary_models.dart';
import '../services/scenario_repository.dart';

class ScenarioListScreen extends StatefulWidget {
  const ScenarioListScreen({
    super.key,
    required this.onSelectScenario,
  });

  final ValueChanged<Scenario> onSelectScenario;

  @override
  State<ScenarioListScreen> createState() => _ScenarioListScreenState();
}

class _ScenarioListScreenState extends State<ScenarioListScreen> {
  String _query = '';
  BoundaryCategory? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final scenarios = ScenarioRepository.starterScenarios.where((s) {
      final matchesCategory = _selectedCategory == null || s.category == _selectedCategory;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          s.title.toLowerCase().contains(q) ||
          s.description.toLowerCase().contains(q) ||
          s.learningGoal.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Practice Scenarios')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search scenarios...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(14)),
              ),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _selectedCategory == null,
                onSelected: (_) => setState(() => _selectedCategory = null),
              ),
              FilterChip(
                label: const Text('Saying No'),
                selected: _selectedCategory == BoundaryCategory.sayingNo,
                onSelected: (_) => setState(() => _selectedCategory = BoundaryCategory.sayingNo),
              ),
              FilterChip(
                label: const Text('Asking for Help'),
                selected: _selectedCategory == BoundaryCategory.askingForHelp,
                onSelected: (_) => setState(() => _selectedCategory = BoundaryCategory.askingForHelp),
              ),
              FilterChip(
                label: const Text('Pressure'),
                selected: _selectedCategory == BoundaryCategory.respondingToPressure,
                onSelected: (_) => setState(() => _selectedCategory = BoundaryCategory.respondingToPressure),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (scenarios.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: Text('No matching scenarios. Try another search.')),
            )
          else
            ...scenarios.map(
              (scenario) => Card(
                margin: const EdgeInsets.only(bottom: 14),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              scenario.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          Chip(label: Text(scenario.difficulty)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(scenario.description),
                      const SizedBox(height: 6),
                      Text(
                        'Goal: ${scenario.learningGoal}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: () => widget.onSelectScenario(scenario),
                              child: const Text('Choose'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          OutlinedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Skipped "${scenario.title}" — no penalty.')),
                              );
                            },
                            child: const Text('Skip'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
