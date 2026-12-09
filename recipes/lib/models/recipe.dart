class Recipe {
  final int id;
  final String name;
  final String cuisine;
  final int cookTimeMinutes;
  final String difficulty;
  final double rating;
  final String image;
  final List<String> ingredients;
  final List<String> instructions;

  const Recipe({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.cookTimeMinutes,
    required this.difficulty,
    required this.rating,
    required this.image,
    required this.ingredients,
    required this.instructions,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
    id: json['id'] as int,
    name: json['name'] as String,
    cuisine: json['cuisine'] as String? ?? '',
    cookTimeMinutes: (json['cookTimeMinutes'] as num).toInt(),
    difficulty: json['difficulty'] as String? ?? '',
    rating: (json['rating'] as num).toDouble(),
    image: json['image'] as String? ?? '',
    ingredients: (json['ingredients'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList(),
    instructions: (json['instructions'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList(),
  );
}
