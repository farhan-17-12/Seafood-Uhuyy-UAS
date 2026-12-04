class Meal {
  final String id;
  final String title;
  final String thumbnailUrl;

  Meal({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] ?? '',
      title: json['strMeal'] ?? '',
      thumbnailUrl: json['strMealThumb'] ?? '',
    );
  }
}

/// Model untuk halaman detail (endpoint lookup.php)
class MealDetail {
  final String id;
  final String title;
  final String category;
  final String area;
  final String instructions;
  final String thumbnailUrl;
  final String youtubeUrl;
  final List<String> ingredients; // sudah digabung dengan takarannya

  MealDetail({
    required this.id,
    required this.title,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnailUrl,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    // API menyimpan bahan sebagai strIngredient1..20 dan strMeasure1..20
    final List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final ing = (json['strIngredient$i'] ?? '').toString().trim();
      final measure = (json['strMeasure$i'] ?? '').toString().trim();
      if (ing.isNotEmpty) {
        ingredients.add(measure.isEmpty ? ing : '$measure $ing');
      }
    }

    return MealDetail(
      id: json['idMeal'] ?? '',
      title: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '-',
      area: json['strArea'] ?? '-',
      instructions: json['strInstructions'] ?? '',
      thumbnailUrl: json['strMealThumb'] ?? '',
      youtubeUrl: json['strYoutube'] ?? '',
      ingredients: ingredients,
    );
  }
}

/// Model untuk menu favorit (disimpan di perangkat)
class FavoriteMeal {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String area; // asal makanan

  FavoriteMeal({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.area,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'thumbnailUrl': thumbnailUrl,
    'area': area,
  };

  factory FavoriteMeal.fromJson(Map<String, dynamic> json) {
    return FavoriteMeal(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      thumbnailUrl: json['thumbnailUrl'] ?? '',
      area: json['area'] ?? '-',
    );
  }

  // Dipakai untuk membuka DetailScreen dari halaman favorit
  Meal toMeal() => Meal(id: id, title: title, thumbnailUrl: thumbnailUrl);
}