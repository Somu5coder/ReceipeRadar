import 'package:material_ui/material_ui.dart';
import '../Data/app_state.dart';
import '../Models/recipe.dart';

class CalorieCalculatorScreen extends StatefulWidget {
  const CalorieCalculatorScreen({super.key});

  @override
  State<CalorieCalculatorScreen> createState() =>
      _CalorieCalculatorScreenState();
}

class _CalorieCalculatorScreenState extends State<CalorieCalculatorScreen> {
  final Map<int, int> _servings = {};

  int get _totalCalories {
    int total = 0;
    for (final recipe in AppState.instance.allRecipes) {
      final count = _servings[recipe.id] ?? 0;
      total += recipe.calories * count;
    }
    return total;
  }

  int get _totalServings =>
      _servings.values.fold(0, (sum, count) => sum + count);

  void _updateServings(Recipe recipe, int delta) {
    setState(() {
      final next = (_servings[recipe.id] ?? 0) + delta;
      if (next <= 0) {
        _servings.remove(recipe.id);
      } else {
        _servings[recipe.id] = next;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final allRecipes = AppState.instance.allRecipes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calorie Calculator'),
        actions: [
          if (_servings.isNotEmpty)
            TextButton(
              onPressed: () => setState(() => _servings.clear()),
              child: const Text('Reset'),
            ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.primary,
                  colorScheme.primary.withValues(alpha: 0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Meal Calories',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$_totalCalories kcal',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$_totalServings ${_totalServings == 1 ? 'serving' : 'servings'}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              itemCount: allRecipes.length,
              itemBuilder: (context, index) {
                final recipe = allRecipes[index];
                final count = _servings[recipe.id] ?? 0;
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(
                      recipe.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('${recipe.calories} kcal / serving'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline_rounded),
                          onPressed: count > 0
                              ? () => _updateServings(recipe, -1)
                              : null,
                        ),
                        Text(
                          '$count',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.add_circle_rounded,
                            color: colorScheme.primary,
                          ),
                          onPressed: () => _updateServings(recipe, 1),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
