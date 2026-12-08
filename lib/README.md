# RecipeRadar

A beginner Flutter app that browses recipes in a grid and shows a detail page for each one.

## Features
- Recipe grid built with `GridView.builder`
- Reusable `RecipeCard` widget with rounded corners and a fixed image height
- Detail screen with a large image, category and area tags, ingredients and instructions
- Network images with loading and error states

## Screenshots
| Home | Detail |
|------|--------|
| ![Home](screenshots/home.png) | ![Detail](screenshots/detail.png) |

## Project structure
```
lib/
  main.dart
  models/recipe.dart
  data/recipes.dart
  screens/home_screen.dart
  screens/recipe_detail_screen.dart
  widgets/recipe_card.dart
```

## Run it
```
flutter pub get
flutter run
```
Use `flutter run -d chrome` to run in the browser.

## What I learned
Widget tree, Column/Row/Expanded, GridView.builder, Image.network, model classes and reusable widgets.

## Next
Fetch recipes from TheMealDB API instead of the hardcoded list.
