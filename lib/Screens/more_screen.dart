import 'package:material_ui/material_ui.dart';
import '../Data/app_state.dart';
import '../Models/recipe.dart';
import 'calorie_calculator_screen.dart';
import 'feedback_screen.dart';
import 'food_tracker_screen.dart';
import 'history_screen.dart';
import 'login_screen.dart';
import 'security_screen.dart';
import 'weekly_meal_todo_screen.dart';

class MoreScreen extends StatelessWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final String? userEmail;
  final int favouritesCount;
  final bool Function(Recipe) isFavourite;
  final void Function(Recipe) onToggleFavourite;

  const MoreScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
    required this.favouritesCount,
    required this.isFavourite,
    required this.onToggleFavourite,
    this.userEmail,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF1F1B18) : Colors.white;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.06);
    final subtitleColor =
        isDark ? const Color(0xFFA8A29E) : const Color(0xFF78716C);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Text(
              'More',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: colorScheme.onSurface,
              ),
            ),
            Text(
              'Account, theme & app preferences',
              style: TextStyle(fontSize: 13, color: subtitleColor),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor:
                        colorScheme.primary.withValues(alpha: 0.14),
                    child: Icon(
                      Icons.person_rounded,
                      color: colorScheme.primary,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userEmail ?? 'Guest Chef',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$favouritesCount saved ${favouritesCount == 1 ? 'recipe' : 'recipes'}',
                          style: TextStyle(fontSize: 13, color: subtitleColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'PREFERENCES',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
                color: subtitleColor,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    value: isDark,
                    onChanged: (_) => onToggleTheme(),
                    secondary: Icon(
                      isDark
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'Dark Mode',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      isDark ? 'Dark theme enabled' : 'Light theme enabled',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(
                      Icons.history_rounded,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'Activity History',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'Logins, viewed & added recipes',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HistoryScreen(
                          isFavourite: isFavourite,
                          onToggleFavourite: onToggleFavourite,
                        ),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(
                      Icons.checklist_rounded,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'Weekly Meal & To-Do',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'Plan weekly meals & portions',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const WeeklyMealTodoScreen(),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(
                      Icons.calculate_outlined,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'Calorie Calculator',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'Calculate total meal calories',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CalorieCalculatorScreen(),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(
                      Icons.fastfood_rounded,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'Everyday Food Tracker',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'Log daily meals & track calories',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FoodTrackerScreen(),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(
                      Icons.security_rounded,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'Security & Privacy',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'OTP verification & App PIN lock',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SecurityScreen(),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(
                      Icons.feedback_outlined,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'Feedback',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'Rate the app & share suggestions',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FeedbackScreen(),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(
                      Icons.menu_book_rounded,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'Recipe Collection',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${AppState.instance.allRecipes.length} curated recipes available',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(
                      Icons.info_outline_rounded,
                      color: colorScheme.primary,
                    ),
                    title: const Text(
                      'About RecipeRadar',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'Version 1.0.0',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (_) => LoginScreen(
                      themeMode: themeMode,
                      onToggleTheme: onToggleTheme,
                    ),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: Icon(
                userEmail == null
                    ? Icons.login_rounded
                    : Icons.logout_rounded,
              ),
              label: Text(
                userEmail == null ? 'Sign In' : 'Sign Out',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
