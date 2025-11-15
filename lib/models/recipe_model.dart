class Recipe {
  final String id;
  final String name;
  final String description;
  final String category;
  final List<String> ingredients;
  final List<String> instructions;
  final String cookingTime;
  final String difficulty;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.ingredients,
    required this.instructions,
    required this.cookingTime,
    required this.difficulty,
  });

  // Convert Recipe to Map for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'ingredients': ingredients,
      'instructions': instructions,
      'cookingTime': cookingTime,
      'difficulty': difficulty,
    };
  }

  // Create Recipe from Map
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      ingredients: List<String>.from(json['ingredients'] ?? []),
      instructions: List<String>.from(json['instructions'] ?? []),
      cookingTime: json['cookingTime'] ?? '',
      difficulty: json['difficulty'] ?? '',
    );
  }

  // Copy with method for updating
  Recipe copyWith({
    String? id,
    String? name,
    String? description,
    String? category,
    List<String>? ingredients,
    List<String>? instructions,
    String? cookingTime,
    String? difficulty,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      ingredients: ingredients ?? this.ingredients,
      instructions: instructions ?? this.instructions,
      cookingTime: cookingTime ?? this.cookingTime,
      difficulty: difficulty ?? this.difficulty,
    );
  }
}