import 'package:material_ui/material_ui.dart';
import '../Models/recipe.dart';
import 'favourites_screen.dart';
import 'home_screen.dart';
import 'more_screen.dart';

/// Parent widget that owns the favourites list so both tabs share the same data.
class MainScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final String? userEmail;

  const MainScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
    this.userEmail,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Recipe> _favourites = [];

  bool _isFavourite(Recipe recipe) =>
      _favourites.any((r) => r.id == recipe.id);

  void _toggleFavourite(Recipe recipe) {
    setState(() {
      if (_isFavourite(recipe)) {
        _favourites.removeWhere((r) => r.id == recipe.id);
      } else {
        _favourites.add(recipe);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps the Home tab's search text when switching tabs
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            isFavourite: _isFavourite,
            onToggleFavourite: _toggleFavourite,
            onToggleTheme: widget.onToggleTheme,
          ),
          FavouritesScreen(
            favourites: _favourites,
            isFavourite: _isFavourite,
            onToggleFavourite: _toggleFavourite,
          ),
          MoreScreen(
            themeMode: widget.themeMode,
            onToggleTheme: widget.onToggleTheme,
            userEmail: widget.userEmail,
            favouritesCount: _favourites.length,
            isFavourite: _isFavourite,
            onToggleFavourite: _toggleFavourite,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white.withValues(alpha: 0.08)
                  : Colors.black.withValues(alpha: 0.06),
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (i) => setState(() => _currentIndex = i),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Discover',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: _favourites.isNotEmpty,
                label: Text('${_favourites.length}'),
                child: const Icon(Icons.favorite_outline),
              ),
              selectedIcon: Badge(
                isLabelVisible: _favourites.isNotEmpty,
                label: Text('${_favourites.length}'),
                child: const Icon(Icons.favorite),
              ),
              label: 'Favourites',
            ),
            const NavigationDestination(
              icon: Icon(Icons.menu_rounded),
              selectedIcon: Icon(Icons.menu_open_rounded),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
