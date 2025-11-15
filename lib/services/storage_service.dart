import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe_model.dart';
import '../utils/constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  // Save recipes to local storage
  Future<void> saveRecipes(List<Recipe> recipes) async {
    final prefs = await SharedPreferences.getInstance();
    final recipesJson = recipes.map((r) => r.toJson()).toList();
    await prefs.setString(AppConstants.storageKey, jsonEncode(recipesJson));
  }

  // Load recipes from local storage
  Future<List<Recipe>> loadRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final recipesString = prefs.getString(AppConstants.storageKey);

    if (recipesString == null || recipesString.isEmpty) {
      return _getDefaultRecipes();
    }

    try {
      final List<dynamic> recipesJson = jsonDecode(recipesString);
      return recipesJson.map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      return _getDefaultRecipes();
    }
  }

  // Add a new recipe
  Future<void> addRecipe(Recipe recipe) async {
    final recipes = await loadRecipes();
    recipes.add(recipe);
    await saveRecipes(recipes);
  }

  // Delete a recipe
  Future<void> deleteRecipe(String id) async {
    final recipes = await loadRecipes();
    recipes.removeWhere((r) => r.id == id);
    await saveRecipes(recipes);
  }

  // Update a recipe
  Future<void> updateRecipe(Recipe recipe) async {
    final recipes = await loadRecipes();
    final index = recipes.indexWhere((r) => r.id == recipe.id);
    if (index != -1) {
      recipes[index] = recipe;
      await saveRecipes(recipes);
    }
  }

  // Get default recipes for first launch
  List<Recipe> _getDefaultRecipes() {
    return [
      Recipe(
        id: '1',
        name: 'Biryani',
        description: 'Aromatic and flavorful rice dish with tender meat and exotic spices',
        category: 'Main Course',
        ingredients: [
          '2 cups Basmati rice',
          '500g chicken',
          '2 onions sliced',
          '4 tomatoes',
          'Biryani masala',
          'Yogurt',
          'Ginger garlic paste',
          'Saffron',
          'Mint and coriander leaves'
        ],
        instructions: [
          'Marinate chicken with yogurt and spices for 30 minutes',
          'Soak rice for 30 minutes',
          'Fry onions until golden brown',
          'Cook marinated chicken with tomatoes',
          'Boil rice until 70% cooked',
          'Layer rice and chicken alternately',
          'Add saffron milk and fried onions',
          'Cook on low heat for 20 minutes'
        ],
        cookingTime: '90 minutes',
        difficulty: 'Medium',
      ),
      Recipe(
        id: '7',
        name: 'Pulao',
        description:
        'Fragrant basmati rice cooked with meat, whole spices, and stock',
        category: 'Main Course',
        ingredients: [
          '500g beef or chicken',
          '3 cups basmati rice',
          'Whole spices',
          '2 onions sliced',
          'Ginger garlic paste',
          'Salt',
          'Oil'
        ],
        instructions: [
          'Fry onions until golden',
          'Add meat and cook until brown',
          'Add spices and water',
          'Cook meat until tender',
          'Add soaked rice',
          'Cook until water evaporates',
          'Steam for 10 minutes'
        ],
        cookingTime: '70 minutes',
        difficulty: 'Medium',
      ),

      Recipe(
        id: '2',
        name: 'Chicken Karahi',
        description: 'Spicy and tangy chicken cooked in a wok with tomatoes and green chilies',
        category: 'Main Course',
        ingredients: [
          '1 kg chicken',
          '4 tomatoes chopped',
          '2 onions sliced',
          'Ginger julienned',
          'Green chilies',
          'Red chili powder',
          'Coriander powder',
          'Garam masala',
          'Fresh coriander'
        ],
        instructions: [
          'Heat oil in karahi',
          'Add chicken and cook until white',
          'Add tomatoes and spices',
          'Cook on high heat until tomatoes break down',
          'Add ginger julienned',
          'Add green chilies',
          'Garnish with fresh coriander',
          'Serve hot with naan'
        ],
        cookingTime: '45 minutes',
        difficulty: 'Easy',
      ),
      Recipe(
        id: '12',
        name: 'Fried Fish',
        description:
        'Crispy spiced fish fillets shallow fried to perfection',
        category: 'Main Course',
        ingredients: [
          '500g fish fillets',
          'Red chili powder',
          'Turmeric',
          'Salt',
          'Lemon juice',
          'Ginger garlic paste',
          'Oil'
        ],
        instructions: [
          'Marinate fish with spices',
          'Rest for 30 minutes',
          'Shallow fry in hot oil',
          'Cook until crispy and golden',
          'Serve with lemon wedges'
        ],
        cookingTime: '35 minutes',
        difficulty: 'Easy',
      ),

      Recipe(
        id: '3',
        name: 'Halwa Puri',
        description: 'Traditional breakfast with sweet semolina halwa and crispy puris',
        category: 'Breakfast',
        ingredients: [
          '1 cup semolina',
          '1 cup sugar',
          '3 cups water',
          'Ghee',
          'Cardamom powder',
          'Food color',
          'Almonds and pistachios',
          'For Puri: wheat flour, salt, oil'
        ],
        instructions: [
          'Roast semolina in ghee until golden',
          'Heat water with sugar',
          'Add sugar syrup to semolina',
          'Cook until thick, add cardamom',
          'For puri: knead flour with salt and water',
          'Roll small puris',
          'Deep fry until golden',
          'Serve hot halwa with puris'
        ],
        cookingTime: '60 minutes',
        difficulty: 'Medium',
      ),
      Recipe(
        id: '4',
        name: 'Nihari',
        description: 'Slow-cooked meat stew with aromatic spices, perfect for breakfast',
        category: 'Breakfast',
        ingredients: [
          '1 kg beef shank',
          '3 onions sliced',
          'Nihari masala',
          'Wheat flour',
          'Ginger garlic paste',
          'Red chili powder',
          'Garam masala',
          'Fresh ginger julienned',
          'Lemon'
        ],
        instructions: [
          'Fry onions until golden',
          'Add meat and cook until sealed',
          'Add nihari masala and water',
          'Slow cook for 6-8 hours',
          'Make paste with flour and water',
          'Add flour paste to thicken',
          'Garnish with ginger and lemon',
          'Serve with naan'
        ],
        cookingTime: '8 hours',
        difficulty: 'Hard',
      ),
      Recipe(
        id: '9',
        name: 'Aloo Paratha',
        description:
        'Stuffed flatbread with spicy mashed potatoes',
        category: 'Breakfast',
        ingredients: [
          'Wheat flour dough',
          'Boiled potatoes',
          'Green chilies',
          'Coriander',
          'Salt',
          'Red chili powder',
          'Ghee'
        ],
        instructions: [
          'Mash potatoes with spices',
          'Roll dough and stuff potato mixture',
          'Cook on tawa with ghee',
          'Serve with yogurt or pickle'
        ],
        cookingTime: '30 minutes',
        difficulty: 'Easy',
      ),

      Recipe(
        id: '5',
        name: 'Gulab Jamun',
        description: 'Sweet milk solid balls soaked in rose-flavored sugar syrup',
        category: 'Dessert',
        ingredients: [
          '1 cup milk powder',
          '1/4 cup flour',
          'Ghee for frying',
          '2 cups sugar',
          '3 cups water',
          'Rose water',
          'Cardamom',
          'Saffron strands'
        ],
        instructions: [
          'Mix milk powder and flour',
          'Add milk to make soft dough',
          'Make small smooth balls',
          'Make sugar syrup with cardamom',
          'Deep fry balls on low heat until golden',
          'Soak fried balls in warm syrup',
          'Let them soak for 2 hours',
          'Serve warm or cold'
        ],
        cookingTime: '3 hours',
        difficulty: 'Medium',
      ),
      Recipe(
        id: '11',
        name: 'Kheer',
        description:
        'Traditional sweet rice pudding cooked with milk and sugar',
        category: 'Dessert',
        ingredients: [
          '1 liter milk',
          '1/4 cup rice',
          'Sugar',
          'Cardamom',
          'Almonds',
          'Pistachios',
          'Saffron'
        ],
        instructions: [
          'Boil milk',
          'Add soaked rice',
          'Cook on low heat',
          'Add sugar and cardamom',
          'Cook until thick',
          'Add nuts and saffron',
          'Serve warm or cold'
        ],
        cookingTime: '2 hours',
        difficulty: 'Medium',
      ),
      Recipe(
        id: '8',
        name: 'Seekh Kabab',
        description:
        'Minced meat mixed with spices and grilled on skewers',
        category: 'Appetizer',
        ingredients: [
          '500g minced beef',
          'Onion chopped',
          'Green chilies',
          'Coriander leaves',
          'Ginger garlic paste',
          'Red chili powder',
          'Cumin powder',
          'Salt'
        ],
        instructions: [
          'Mix all ingredients with minced meat',
          'Refrigerate for 30 minutes',
          'Shape mixture on skewers',
          'Grill or pan fry until cooked',
          'Serve with chutney'
        ],
        cookingTime: '40 minutes',
        difficulty: 'Easy',
      ),
      Recipe(
        id: '10',
        name: 'Shami Kabab',
        description:
        'Soft patties made with meat and lentils, perfect for snacks',
        category: 'Appetizer',
        ingredients: [
          '500g beef',
          '1 cup chana dal',
          'Onion',
          'Ginger garlic',
          'Green chilies',
          'Whole spices',
          'Eggs'
        ],
        instructions: [
          'Cook meat, dal, and spices together',
          'Blend mixture into paste',
          'Add chopped onions and chilies',
          'Shape into patties',
          'Shallow fry until golden'
        ],
        cookingTime: '90 minutes',
        difficulty: 'Medium',
      ),

      Recipe(
        id: '6',
        name: 'Chicken Tikka',
        description: 'Grilled marinated chicken pieces with smoky flavor',
        category: 'Appetizer',
        ingredients: [
          '500g boneless chicken',
          'Yogurt',
          'Tikka masala',
          'Lemon juice',
          'Ginger garlic paste',
          'Red chili powder',
          'Cumin powder',
          'Oil',
          'Chat masala'
        ],
        instructions: [
          'Cut chicken into cubes',
          'Mix all marinade ingredients',
          'Marinate chicken for 4 hours',
          'Thread chicken on skewers',
          'Grill or bake until charred',
          'Baste with oil while cooking',
          'Sprinkle chat masala',
          'Serve with mint chutney'
        ],
        cookingTime: '5 hours',
        difficulty: 'Easy',
      ),
    ];
  }
}