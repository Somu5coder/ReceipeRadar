import 'package:material_ui/material_ui.dart';
import '../Data/app_state.dart';
import '../Models/recipe.dart';
import 'recipe_detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  final bool Function(Recipe) isFavourite;
  final void Function(Recipe) onToggleFavourite;

  const HistoryScreen({
    super.key,
    required this.isFavourite,
    required this.onToggleFavourite,
  });

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '${dt.day}/${dt.month}/${dt.year} · $h:$m';
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Activity History'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Viewed'),
              Tab(text: 'Logins'),
              Tab(text: 'Added'),
            ],
          ),
        ),
        body: ListenableBuilder(
          listenable: AppState.instance,
          builder: (context, _) {
            final state = AppState.instance;
            return TabBarView(
              children: [
                state.viewHistory.isEmpty
                    ? const _EmptyHistory(label: 'No recipes viewed yet')
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: state.viewHistory.length,
                        itemBuilder: (context, i) {
                          final item = state.viewHistory[i];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  item.recipe.imageUrl,
                                  width: 48,
                                  height: 48,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) =>
                                      const Icon(Icons.restaurant),
                                ),
                              ),
                              title: Text(
                                item.recipe.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                              subtitle: Text(_formatTime(item.timestamp)),
                              trailing: Text('${item.recipe.calories} kcal'),
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => RecipeDetailScreen(
                                    recipe: item.recipe,
                                    isFavourite: isFavourite(item.recipe),
                                    onToggleFavourite: () =>
                                        onToggleFavourite(item.recipe),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                state.loginHistory.isEmpty
                    ? const _EmptyHistory(label: 'No login records yet')
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: state.loginHistory.length,
                        itemBuilder: (context, i) {
                          final item = state.loginHistory[i];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.login_rounded),
                              ),
                              title: Text(
                                item.email,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                              subtitle: Text(_formatTime(item.timestamp)),
                            ),
                          );
                        },
                      ),
                state.addedRecipes.isEmpty
                    ? const _EmptyHistory(label: 'No recipes added yet')
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: state.addedRecipes.length,
                        itemBuilder: (context, i) {
                          final recipe = state.addedRecipes[i];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.add_circle_outline_rounded),
                              ),
                              title: Text(
                                recipe.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                              subtitle:
                                  Text('${recipe.category} · ${recipe.area}'),
                              trailing: Text('${recipe.calories} kcal'),
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => RecipeDetailScreen(
                                    recipe: recipe,
                                    isFavourite: isFavourite(recipe),
                                    onToggleFavourite: () =>
                                        onToggleFavourite(recipe),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  final String label;
  const _EmptyHistory({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        label,
        style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
      ),
    );
  }
}
