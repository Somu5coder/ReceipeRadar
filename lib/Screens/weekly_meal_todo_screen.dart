import 'package:material_ui/material_ui.dart';

class _WeeklyTodoItem {
  final String day;
  final String note;
  final int portions;
  bool done = false;

  _WeeklyTodoItem({
    required this.day,
    required this.note,
    required this.portions,
  });
}

class WeeklyMealTodoScreen extends StatefulWidget {
  const WeeklyMealTodoScreen({super.key});

  @override
  State<WeeklyMealTodoScreen> createState() => _WeeklyMealTodoScreenState();
}

class _WeeklyMealTodoScreenState extends State<WeeklyMealTodoScreen> {
  static const _days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  final List<_WeeklyTodoItem> _items = [
    _WeeklyTodoItem(day: 'Monday', note: 'Prep Spaghetti Carbonara', portions: 2),
    _WeeklyTodoItem(day: 'Wednesday', note: 'Chicken Tikka Masala', portions: 3),
    _WeeklyTodoItem(day: 'Friday', note: 'Fresh Greek Salad bowl', portions: 1),
  ];

  void _showAddDialog() {
    String selectedDay = _days.first;
    final noteCtrl = TextEditingController();
    int portions = 1;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add Weekly Meal Note'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: selectedDay,
                decoration: InputDecoration(
                  labelText: 'Day',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: _days
                    .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => selectedDay = v);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: noteCtrl,
                decoration: InputDecoration(
                  labelText: 'Meal / To-Do Note',
                  hintText: 'e.g. Cook Pasta, Buy veggies',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Portions',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline_rounded),
                        onPressed: portions > 1
                            ? () => setDialogState(() => portions--)
                            : null,
                      ),
                      Text(
                        '$portions',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline_rounded),
                        onPressed: () => setDialogState(() => portions++),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final text = noteCtrl.text.trim();
                if (text.isEmpty) return;
                setState(() {
                  _items.add(
                    _WeeklyTodoItem(
                      day: selectedDay,
                      note: text,
                      portions: portions,
                    ),
                  );
                });
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Weekly Meal & To-Do')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Note'),
      ),
      body: _items.isEmpty
          ? Center(
              child: Text(
                'No weekly meal notes yet.\nTap "Add Note" to plan your week.',
                textAlign: TextAlign.center,
                style: TextStyle(color: colorScheme.onSurfaceVariant),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: CheckboxListTile(
                    value: item.done,
                    onChanged: (v) => setState(() => item.done = v ?? false),
                    title: Text(
                      item.note,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        decoration:
                            item.done ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text(
                      '${item.day} · ${item.portions} ${item.portions == 1 ? 'portion' : 'portions'}',
                    ),
                    secondary: IconButton(
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () => setState(() => _items.removeAt(index)),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
