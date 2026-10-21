import 'dart:convert';
import "package:http/http.dart" as http;
import '../models/meal_model.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1/filter.php?c=Seafood';

  // Fungsi untuk mengambil daftar makanan dari API
  Future<List<Meal>> fetchMeals() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> mealsJson = data['meals'];

        return mealsJson.map((json) => Meal.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data dari server (Status Code: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan jaringan/koneksi: $e');
    }
  }
}