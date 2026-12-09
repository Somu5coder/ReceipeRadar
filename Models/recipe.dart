class Recipe {
  final String id;
  final String name;
  final String category;
  final String area;
  final String imageUrl;
  final List<String> ingredients;
  final String instructions;

  const Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.imageUrl,
    required this.ingredients,
    required this.instructions,
  });

  /// Builds a Recipe from one "meal" object returned by TheMealDB.
  factory Recipe.fromJson(Map<String, dynamic> json) {
    // The API has strIngredient1 .. strIngredient20 and strMeasure1 .. strMeasure20.
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final ingredient = (json['strIngredient$i'] as String?)?.trim() ?? '';
      final measure = (json['strMeasure$i'] as String?)?.trim() ?? '';
      if (ingredient.isNotEmpty) {
        ingredients.add(measure.isEmpty ? ingredient : '$ingredient - $measure');
      }
    }

    return Recipe(
      id: (json['idMeal'] as String?) ?? '',
      name: (json['strMeal'] as String?) ?? 'Unknown recipe',
      category: (json['strCategory'] as String?) ?? '',
      area: (json['strArea'] as String?) ?? '',
      imageUrl: (json['strMealThumb'] as String?) ?? '',
      ingredients: ingredients,
      instructions: (json['strInstructions'] as String?)?.trim() ?? '',
    );
  }
}
