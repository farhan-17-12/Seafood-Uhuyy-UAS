import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../services/favorite_service.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoriteService _service = FavoriteService();
  late Future<List<FavoriteMeal>> _futureFavs;
  String _selectedArea = 'Semua';

  @override
  void initState() {
    super.initState();
    _futureFavs = _service.getFavorites();
  }

  void _reload() {
    setState(() {
      _futureFavs = _service.getFavorites();
    });
  }

  Future<void> _remove(FavoriteMeal meal) async {
    await _service.remove(meal.id);
    if (!mounted) return;
    _reload();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${meal.title} dihapus dari favorit')),
    );
  }

  Future<void> _openDetail(FavoriteMeal meal) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(meal: meal.toMeal())),
    );
    if (!mounted) return;
    _reload(); // favorit bisa berubah di halaman detail
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Favorit'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<List<FavoriteMeal>>(
        future: _futureFavs,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final favs = snapshot.data ?? [];

          if (favs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                    SizedBox(height: 12),
                    Text(
                      'Belum ada menu favorit.\nTekan ikon hati pada halaman detail untuk menambahkan.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          // Daftar asal makanan unik untuk filter
          final areas = favs.map((f) => f.area).toSet().toList()..sort();
          final chips = ['Semua', ...areas];
          if (!chips.contains(_selectedArea)) _selectedArea = 'Semua';

          final filtered = _selectedArea == 'Semua'
              ? favs
              : favs.where((f) => f.area == _selectedArea).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Text(
                  '${favs.length} menu favorit dari ${areas.length} negara asal',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              SizedBox(
                height: 52,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: chips.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final area = chips[index];
                    return Center(
                      child: ChoiceChip(
                        label: Text(area),
                        selected: _selectedArea == area,
                        onSelected: (_) => setState(() => _selectedArea = area),
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final meal = filtered[index];
                    return Card(
                      elevation: 3,
                      clipBehavior: Clip.antiAlias,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: InkWell(
                        onTap: () => _openDetail(meal),
                        child: Row(
                          children: [
                            Image.network(
                              meal.thumbnailUrl,
                              width: 96,
                              height: 96,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const SizedBox(
                                width: 96,
                                height: 96,
                                child: Icon(Icons.broken_image),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    meal.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      const Icon(Icons.public, size: 16),
                                      const SizedBox(width: 4),
                                      Text('Asal: ${meal.area}'),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              tooltip: 'Hapus dari favorit',
                              onPressed: () => _remove(meal),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}