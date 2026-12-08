# RecipeRadar 📖🍳

A modern Flutter recipe discovery and meal-planning app with a **Book of Recipes** opening animation, **Dark Mode**, **Calorie Calculator**, **Activity History**, and **Weekly Meal & To-Do** planner.

---

## ✨ Features

- **Book of Recipes Opening**: Animated 3D book-cover intro that opens into the app.
- **Login & Guest Mode**: Email/password sign-in with validation, or **Continue as Guest**.
- **Dark & Light Mode**: Full Material 3 dark and light themes with instant toggle from the header or **More** menu.
- **Discover & Filter**: Search recipes by name and filter by category chips.
- **Add Recipe**: Create and save custom recipes with ingredients, calories (`kcal`), and step-by-step cooking instructions.
- **Recipe Details**: Collapsible hero image, checkable ingredients list, calorie badge, and numbered cooking instructions.
- **Favourites**: Save/unsave recipes with a live badge counter on the navigation bar.
- **Calorie Calculator**: Select recipes and adjust servings to calculate total meal calories.
- **Activity History**: Track login history, recently viewed recipes, and newly added recipes.
- **Weekly Meal & To-Do**: Plan weekly meals (`Monday`–`Sunday`) with portion counts and completion checkboxes.

---

## 📸 Screenshots

> Add your app screenshots inside a `screenshots/` folder and update the paths below:

| Book Cover | Discover (Dark Mode) | Recipe Detail |
| :---: | :---: | :---: |
| ![Book Cover](screenshots/book_cover.png) | ![Discover](screenshots/discover.png) | ![Detail](screenshots/detail.png) |

| Calorie Calculator | Weekly Meal & To-Do | More Menu |
| :---: | :---: | :---: |
| ![Calorie Calculator](screenshots/calories.png) | ![Weekly Todo](screenshots/weekly_todo.png) | ![More](screenshots/more.png) |

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.14.0`)

### Installation & Run
1. **Clone the repository**
   ```bash
   git clone https://github.com/<your-username>/RecipeRadar.git
   cd RecipeRadar
   ```
2. **Install dependencies**
   ```bash
   flutter pub get
   ```
3. **Run the app**
   ```bash
   flutter run
   ```
   *(For web: `flutter run -d chrome`)*

---

## 📁 Project Structure

```text
lib/
├── main.dart                          # App entry point, Light & Dark Material 3 themes
├── Data/
│   ├── app_state.dart                 # Shared state for custom recipes & activity history
│   └── recipes.dart                   # Built-in recipe dataset
├── Models/
│   └── recipe.dart                    # Recipe data model (with calories)
├── Screens/
│   ├── book_cover_screen.dart         # 3D Book of Recipes opening animation
│   ├── login_screen.dart              # Sign in & Guest access
│   ├── main_screen.dart               # Bottom NavigationBar (Discover, Favourites, More)
│   ├── home_screen.dart               # Search, category chips, recipe grid, Add Recipe FAB
│   ├── favourites_screen.dart         # Saved recipes tab
│   ├── recipe_detail_screen.dart      # Hero image, checkable ingredients, numbered steps
│   ├── add_recipe_screen.dart         # Form to add custom recipes
│   ├── more_screen.dart               # Profile, Dark Mode toggle, tools & sign out
│   ├── history_screen.dart            # Viewed, Login, and Added recipe history
│   ├── calorie_calculator_screen.dart # Meal & serving calorie calculator
│   └── weekly_meal_todo_screen.dart   # Weekly meal & portion to-do planner
└── Widgets/
    ├── recipe_card.dart               # Modern recipe card with Hero image & favourite toggle
    └── recipe_grid.dart               # Responsive 2-column / 4-column grid
```

---

## 🛠️ Built With
- **Flutter** & **Material 3**
- **Provider** & **Shared Preferences**
- **HTTP**
