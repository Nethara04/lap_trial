import 'package:material_ui/material_ui.dart';

class PhraseLibraryScreen extends StatefulWidget {
  const PhraseLibraryScreen({super.key});

  @override
  State<PhraseLibraryScreen> createState() => _PhraseLibraryScreenState();
}

class _PhraseLibraryScreenState extends State<PhraseLibraryScreen> {
  String _query = '';
  final Set<int> _bookmarked = {};
  final List<_PhraseItem> _phrases = [
    _PhraseItem(category: 'Setting Boundaries', text: 'I’m not able to take that on right now.'),
    _PhraseItem(category: 'Setting Boundaries', text: 'I have plans tonight, so I’ll have to say no.'),
    _PhraseItem(category: 'Asking for Help', text: 'I’m stuck on this part—could you walk through it with me?'),
    _PhraseItem(category: 'Asking for Help', text: 'Could we review this together for ten minutes?'),
    _PhraseItem(category: 'Responding Calmly', text: 'I hear you, and my answer is still no.'),
    _PhraseItem(category: 'Responding Calmly', text: 'I’m going to take a short break and come back to this.'),
  ];

  void _editPhrase(int index) {
    final controller = TextEditingController(text: _phrases[index].text);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit phrase'),
        content: TextField(controller: controller, maxLines: 2),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final updated = controller.text.trim();
              if (updated.isNotEmpty) {
                setState(() => _phrases[index] = _PhraseItem(category: _phrases[index].category, text: updated));
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final filtered = _phrases.asMap().entries.where((e) {
      return q.isEmpty ||
          e.value.text.toLowerCase().contains(q) ||
          e.value.category.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Phrase Library')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.6),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Safety reminder: If a situation ever feels unsafe or threatening, you can leave instead of continuing a confrontation.',
              ),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search phrases...',
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
          const SizedBox(height: 14),
          ...filtered.map((entry) {
            final idx = entry.key;
            final item = entry.value;
            final isSaved = _bookmarked.contains(idx);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text(item.text),
                subtitle: Text(item.category),
                trailing: Wrap(
                  spacing: 4,
                  children: [
                    IconButton(
                      tooltip: isSaved ? 'Remove bookmark' : 'Bookmark phrase',
                      icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
                      onPressed: () {
                        setState(() {
                          if (isSaved) {
                            _bookmarked.remove(idx);
                          } else {
                            _bookmarked.add(idx);
                          }
                        });
                      },
                    ),
                    IconButton(
                      tooltip: 'Edit phrase',
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _editPhrase(idx),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _PhraseItem {
  const _PhraseItem({required this.category, required this.text});

  final String category;
  final String text;
}
