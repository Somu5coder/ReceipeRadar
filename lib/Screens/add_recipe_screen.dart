import 'package:material_ui/material_ui.dart';
import '../Data/app_state.dart';
import '../Models/recipe.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController(text: 'Dinner');
  final _areaCtrl = TextEditingController(text: 'Homemade');
  final _caloriesCtrl = TextEditingController(text: '420');
  final _imageCtrl = TextEditingController();
  final _ingredientsCtrl = TextEditingController();
  final _instructionsCtrl = TextEditingController();

  static const _defaultImage =
      'https://www.themealdb.com/images/media/meals/ustsqw1468250014.jpg';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _categoryCtrl.dispose();
    _areaCtrl.dispose();
    _caloriesCtrl.dispose();
    _imageCtrl.dispose();
    _ingredientsCtrl.dispose();
    _instructionsCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final ingredients = _ingredientsCtrl.text
        .split(RegExp(r'[\n,]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final recipe = Recipe(
      id: DateTime.now().millisecondsSinceEpoch,
      name: _nameCtrl.text.trim(),
      category: _categoryCtrl.text.trim(),
      area: _areaCtrl.text.trim(),
      calories: int.tryParse(_caloriesCtrl.text.trim()) ?? 380,
      imageUrl: _imageCtrl.text.trim().isEmpty
          ? _defaultImage
          : _imageCtrl.text.trim(),
      ingredients: ingredients.isEmpty ? ['1 serving'] : ingredients,
      instructions: _instructionsCtrl.text.trim(),
    );

    AppState.instance.addRecipe(recipe);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Recipe')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: 'Recipe Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter a recipe name' : null,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _categoryCtrl,
                    decoration: InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _areaCtrl,
                    decoration: InputDecoration(
                      labelText: 'Cuisine / Area',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _caloriesCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Calories (kcal)',
                prefixIcon: const Icon(Icons.local_fire_department_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              validator: (v) {
                final n = int.tryParse(v?.trim() ?? '');
                if (n == null || n <= 0) return 'Enter valid calories';
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _imageCtrl,
              decoration: InputDecoration(
                labelText: 'Image URL (optional)',
                hintText: 'https://...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _ingredientsCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Ingredients (comma or new line separated)',
                hintText: '200g pasta, 2 cloves garlic, Olive oil',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Add at least one ingredient'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _instructionsCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Cooking Instructions',
                hintText: 'Step 1: Prep ingredients...\nStep 2: Cook...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Enter cooking instructions'
                  : null,
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: _save,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.add_rounded),
              label: const Text(
                'Save Recipe',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
