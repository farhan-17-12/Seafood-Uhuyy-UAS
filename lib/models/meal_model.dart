class Meal {
  final String id;
  final String title;
  final String thumbnailUrl;

  Meal({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
  });

  // Factory constructor untuk mengonversi JSON map ke objek Meal
  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] ?? '',
      title: json['strMeal'] ?? '',
      thumbnailUrl: json['strMealThumb'] ?? '',
    );
  }git
}