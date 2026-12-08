import 'package:flutter_application_1/Models/recipe.dart';
import 'package:flutter_application_1/Screens/recipe_detail_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'recipe_card.dart';

/// Shared grid used by both the Home and Favourites tabs.
class RecipeGrid extends StatelessWidget {
  final List<Recipe> recipes;
  final bool Function(Recipe) isFavourite;
  final void Function(Recipe) onToggleFavourite;

  const RecipeGrid({
    super.key,
    required this.recipes,
    required this.isFavourite,
    required this.onToggleFavourite,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 800 ? 4 : 2;
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: recipes.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final recipe = recipes[index];
            return RecipeCard(
              recipe: recipe,
              isFavourite: isFavourite(recipe),
              onFavouriteTap: () => onToggleFavourite(recipe),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecipeDetailScreen(
                    recipe: recipe,
                    isFavourite: isFavourite(recipe),
                    onToggleFavourite: () => onToggleFavourite(recipe),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
