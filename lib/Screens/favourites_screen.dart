import 'package:material_ui/material_ui.dart';
import '../Models/recipe.dart';
import '../Widgets/recipe_grid.dart';

class FavouritesScreen extends StatelessWidget {
  final List<Recipe> favourites;
  final bool Function(Recipe) isFavourite;
  final void Function(Recipe) onToggleFavourite;

  const FavouritesScreen({
    super.key,
    required this.favourites,
    required this.isFavourite,
    required this.onToggleFavourite,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final subtitleColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFFA8A29E)
        : const Color(0xFF78716C);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Favourites',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: onSurface,
                    ),
                  ),
                  Text(
                    favourites.isEmpty
                        ? 'Your saved recipes will appear here'
                        : '${favourites.length} saved ${favourites.length == 1 ? 'recipe' : 'recipes'}',
                    style: TextStyle(
                      fontSize: 13,
                      color: subtitleColor,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: favourites.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: primary.withValues(alpha: 0.08),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.favorite_border_rounded,
                                size: 48,
                                color: primary,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No favourites yet',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: onSurface,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Tap the heart on any recipe to save it for later',
                              style: TextStyle(color: subtitleColor),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  : RecipeGrid(
                      recipes: favourites,
                      isFavourite: isFavourite,
                      onToggleFavourite: onToggleFavourite,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
