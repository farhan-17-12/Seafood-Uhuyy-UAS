# 🍲 Aplikasi Katalog Kuliner Seafood (UTS & UAS Pemrograman Mobile)

Aplikasi mobile berbasis **Flutter** dan **Dart** yang menyajikan katalog kuliner makanan laut (*seafood*) secara dinamis menggunakan REST API dari [TheMealDB](https://www.themealdb.com/api.php).

Proyek ini dikembangkan untuk memenuhi Tugas **Ujian Tengah Semester (UTS)** dan dilanjutkan pada **Ujian Akhir Semester (UAS)** Mata Kuliah **Pemrograman Mobile**.

---

## 📱 Fitur Utama

### Fitur UTS
- **Integrasi REST API Dinamis**: Mengambil data menu kuliner *seafood* secara *real-time* dari endpoint API.
- **Tampilan Grid View Responsif**: Menyajikan daftar menu dalam tata letak kisi (*grid*) 2 kolom yang rapi, lengkap dengan gambar dan nama hidangan.
- **Indikator Pemuatan Data (Loading State)**: Menampilkan animasi *loading* (`CircularProgressIndicator`) saat data sedang diunduh.
- **Penanganan Kesalahan (Error Handling)**: Menampilkan info error beserta tombol *retry* jika koneksi internet terganggu.
- **Fitur Refresh Data**: Pengguna dapat memuat ulang data kapan saja melalui tombol *action* pada AppBar.

### Fitur Lanjutan UAS ✨
- **Halaman Detail Resep**: Menekan kartu menu membuka halaman baru berisi gambar besar, kategori, asal negara, daftar bahan beserta takaran, dan cara memasak (endpoint `lookup.php`).
- **Navigasi Antarhalaman**: Menggunakan `Navigator.push` dan `MaterialPageRoute`, dilengkapi animasi `Hero` pada gambar makanan.
- **Pencarian Menu**: Kolom pencarian di halaman utama yang menyaring menu secara langsung (*real-time*) tanpa *request* tambahan ke server, tidak membedakan huruf besar dan kecil.
- **Menu Favorit**: Tandai menu dengan ikon hati ❤️ pada halaman detail. Data disimpan di perangkat menggunakan `shared_preferences` sehingga tetap ada setelah aplikasi ditutup.
- **Halaman Favorit dan Asal Makanan**: Menampilkan seluruh menu favorit beserta negara asalnya, dengan filter berdasarkan asal makanan dan tombol hapus.

---

## 🛠️ Teknologi & Package

| Teknologi | Kegunaan |
|---|---|
| Flutter & Dart | Framework dan bahasa pemrograman |
| Material Design 3 | Desain antarmuka |
| [`http`](https://pub.dev/packages/http) | Komunikasi dengan REST API |
| [`shared_preferences`](https://pub.dev/packages/shared_preferences) | Penyimpanan menu favorit di perangkat |
| [TheMealDB API](https://www.themealdb.com/api.php) | Sumber data kuliner |

### Endpoint yang digunakan

| Kegunaan | Endpoint |
|---|---|
| Daftar makanan (halaman utama) | `https://www.themealdb.com/api/json/v1/1/filter.php?c=Seafood` |
| Detail makanan (halaman detail) | `https://www.themealdb.com/api/json/v1/1/lookup.php?i={idMeal}` |

---

## 📂 Struktur Folder

```
lib/
├── models/
│   └── meal_model.dart          # Meal, MealDetail, FavoriteMeal
├── services/
│   ├── api_service.dart         # Pemanggilan HTTP ke API
│   └── favorite_service.dart    # Penyimpanan favorit (shared_preferences)
├── views/
│   ├── home_screen.dart         # Halaman utama + pencarian
│   ├── detail_screen.dart       # Halaman detail resep
│   └── favorites_screen.dart    # Halaman menu favorit
└── main.dart                    # Entry point aplikasi
```

Proyek menggunakan pola pemisahan **Model – Service – View** agar kode rapi dan mudah dikembangkan.

---

## 🚀 Cara Menjalankan

1. Pastikan [Flutter SDK](https://docs.flutter.dev/get-started/install) sudah terpasang.
2. Clone repository ini:
   ```bash
   git clone https://github.com/farhan-17-12/Seafood-Uhuyy-UAS.git
   cd Seafood-Uhuyy-UAS
   ```
3. Unduh dependensi:
   ```bash
   flutter pub get
   ```
4. Jalankan aplikasi pada emulator atau perangkat yang terhubung (perlu koneksi internet):
   ```bash
   flutter run
   ```

---

## 📸 Tampilan Aplikasi

| Halaman Utama | Pencarian | Detail Resep | Menu Favorit |
|:---:|:---:|:---:|:---:|
| ![Halaman Utama](screenshots/home.png) | ![Pencarian](screenshots/search.png) | ![Detail](screenshots/detail.png) | ![Favorit](screenshots/favorites.png) |

---

## 👤 Identitas

| | |
|---|---|
| **Nama** | Achmad Farhan Maulana |
| **NIM** | 240605110058 |
| **Kelas** | B |
| **Mata Kuliah** | Pemrograman Mobile |
| **Kampus** | Teknik Informatika, UIN Maulana Malik Ibrahim Malang |

---

## 📄 Lisensi

Proyek ini dibuat untuk keperluan pembelajaran. Data resep dan gambar bersumber dari [TheMealDB](https://www.themealdb.com/).
