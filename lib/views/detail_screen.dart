import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../services/favorite_service.dart';

class DetailScreen extends StatefulWidget {
  final Meal meal;

  const DetailScreen({super.key, required this.meal});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Future<MealDetail> _futureDetail;
  final FavoriteService _favService = FavoriteService();
  MealDetail? _detail;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadDetail();
    _loadFavorite();
  }

  void _loadDetail() {
    _futureDetail = ApiService().fetchMealDetail(widget.meal.id).then((d) {
      _detail = d; // disimpan agar bisa dipakai tombol favorit
      return d;
    });
  }

  Future<void> _loadFavorite() async {
    final fav = await _favService.isFavorite(widget.meal.id);
    if (!mounted) return;
    setState(() => _isFavorite = fav);
  }

  Future<void> _toggleFavorite() async {
    final d = _detail;
    if (d == null) return; // detail belum selesai dimuat

    if (_isFavorite) {
      await _favService.remove(d.id);
    } else {
      await _favService.add(FavoriteMeal(
        id: d.id,
        title: d.title,
        thumbnailUrl: d.thumbnailUrl,
        area: d.area, // asal makanan
      ));
    }
    if (!mounted) return;
    setState(() => _isFavorite = !_isFavorite);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite
            ? 'Ditambahkan ke favorit'
            : 'Dihapus dari favorit'),
      ),
    );
  }

  void _retry() {
    setState(_loadDetail);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.meal.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            tooltip: _isFavorite ? 'Hapus dari favorit' : 'Tambah ke favorit',
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: FutureBuilder<MealDetail>(
        future: _futureDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 56, color: Colors.red),
                    const SizedBox(height: 12),
                    Text(
                      snapshot.error.toString().replaceFirst('Exception: ', ''),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _retry,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final detail = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar besar (Hero animation dari halaman utama)
                Hero(
                  tag: 'meal-${widget.meal.id}',
                  child: Image.network(
                    detail.thumbnailUrl,
                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox(
                      height: 260,
                      child: Center(child: Icon(Icons.broken_image, size: 48)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        detail.title,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          Chip(
                            avatar: const Icon(Icons.category, size: 18),
                            label: Text(detail.category),
                          ),
                          Chip(
                            avatar: const Icon(Icons.public, size: 18),
                            label: Text(detail.area),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Bahan-bahan',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...detail.ingredients.map(
                            (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('•  '),
                              Expanded(child: Text(item)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Cara Memasak',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(detail.instructions, textAlign: TextAlign.justify),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}