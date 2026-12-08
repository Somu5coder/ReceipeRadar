import '../Models/recipe.dart';

// Image URLs come from TheMealDB. Open each one in a browser to confirm it
// still loads; the app shows a fallback icon if one is broken.
const recipes = [
  Recipe(
    id: 1,
    name: 'Spicy Arrabiata Penne',
    category: 'Vegetarian',
    area: 'Italian',
    imageUrl: 'https://www.themealdb.com/images/media/meals/ustsqw1468250014.jpg',
    ingredients: [
      'Penne rigate - 1 pound',
      'Olive oil - 1/4 cup',
      'Garlic - 3 cloves',
      'Chopped tomatoes - 1 tin',
      'Red chilli flakes - 1/2 tsp',
      'Fresh basil - 6 leaves',
    ],
    instructions:
        'Bring a large pot of salted water to a boil and cook the penne until al dente. '
        'Meanwhile, heat the olive oil and gently fry the garlic and chilli flakes for a minute. '
        'Add the tomatoes and simmer for 15 minutes. '
        'Drain the pasta, toss it with the sauce, and finish with torn basil.',
  ),
  Recipe(
    id: 2,
    name: 'Chicken Handi',
    category: 'Chicken',
    area: 'Indian',
    imageUrl: 'https://www.themealdb.com/images/media/meals/wyxwsp1486979827.jpg',
    ingredients: [
      'Chicken - 1.2 kg',
      'Onion - 5 sliced',
      'Tomatoes - 2 chopped',
      'Yogurt - 1/2 cup',
      'Ginger garlic paste - 1 tbsp',
      'Garam masala - 1 tsp',
    ],
    instructions:
        'Heat oil in a heavy pot and fry the onions until golden. '
        'Add the ginger garlic paste, tomatoes and spices and cook until the oil separates. '
        'Add the chicken and yogurt, cover, and cook on low heat for 30 to 40 minutes. '
        'Garnish with coriander and serve with naan.',
  ),
  Recipe(
    id: 3,
    name: 'Teriyaki Chicken Casserole',
    category: 'Chicken',
    area: 'Japanese',
    imageUrl: 'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
    ingredients: [
      'Soy sauce - 3/4 cup',
      'Water - 1/2 cup',
      'Brown sugar - 1/4 cup',
      'Ground ginger - 1/2 tsp',
      'Chicken breasts - 2',
      'Rice - 3 cups cooked',
    ],
    instructions:
        'Mix the soy sauce, water, sugar and ginger in a pan and simmer until slightly thick. '
        'Add the chicken and cook through. '
        'Slice the chicken, return it to the sauce, and serve over hot rice.',
  ),
  Recipe(
    id: 4,
    name: 'Beef and Mustard Pie',
    category: 'Beef',
    area: 'British',
    imageUrl: 'https://www.themealdb.com/images/media/meals/sytuqu1511553755.jpg',
    ingredients: [
      'Beef - 1 kg cubed',
      'Plain flour - 2 tbsp',
      'Onion - 2 chopped',
      'Beef stock - 400 ml',
      'English mustard - 2 tbsp',
      'Puff pastry - 1 sheet',
    ],
    instructions:
        'Brown the beef in flour-dusted batches, then soften the onions in the same pot. '
        'Add stock and mustard, cover, and simmer for 2 hours until tender. '
        'Spoon into a dish, top with pastry, and bake at 200C for 25 minutes until golden.',
  ),
  Recipe(
    id: 5,
    name: 'Apple Frangipan Tart',
    category: 'Dessert',
    area: 'British',
    imageUrl: 'https://www.themealdb.com/images/media/meals/wxywrq1468235067.jpg',
    ingredients: [
      'Sweet pastry case - 1',
      'Butter - 125 g',
      'Caster sugar - 125 g',
      'Ground almonds - 125 g',
      'Eggs - 2',
      'Apples - 3 sliced',
    ],
    instructions:
        'Beat the butter and sugar, then mix in the eggs and ground almonds. '
        'Spread the mixture in the pastry case and arrange the apple slices on top. '
        'Bake at 180C for about 35 minutes until golden and set.',
  ),
  Recipe(
    id: 6,
    name: 'Lentil Soup',
    category: 'Side',
    area: 'Turkish',
    imageUrl: 'https://www.themealdb.com/images/media/meals/58oia61564916529.jpg',
    ingredients: [
      'Red lentils - 1 cup',
      'Onion - 1 chopped',
      'Carrot - 1 diced',
      'Vegetable stock - 1 litre',
      'Paprika - 1 tsp',
      'Lemon - 1',
    ],
    instructions:
        'Saute the onion and carrot in oil until soft. '
        'Add the lentils, stock and paprika and simmer for 25 minutes. '
        'Blend until smooth and serve with a squeeze of lemon.',
  ),
];
