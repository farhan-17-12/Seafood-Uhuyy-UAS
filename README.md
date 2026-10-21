# 🍲 Aplikasi Katalog Kuliner Seafood (UTS Pemrograman Mobile)

Aplikasi mobile berbasis **Flutter** dan **Dart** yang menyajikan katalog kuliner makanan laut (*seafood*) secara dinamis menggunakan REST API dari [TheMealDB](https://www.themealdb.com/).

Proyek ini dikembangkan untuk memenuhi Tugas Ujian Tengah Semester (UTS) Mata Kuliah **Pemrograman Mobile**.

---

## 📱 Fitur Utama

- **Integrasi REST API Dinamis**: Mengambil data menu kuliner *seafood* secara *real-time* dari endpoint API.
- **Tampilan Grid View Responsif**: Menyajikan daftar menu dalam tata letak kisi (*grid*) 2 kolom yang rapi, lengkap dengan gambar dan nama hidangan.
- **Indikator Pemuatan Data (Loading State)**: Menampilkan animasi *loading* (`CircularProgressIndicator`) saat data sedang diunduh.
- **Penanganan Kesalahan (Error Handling)**: Menampilkan info error beserta tombol *retry* jika koneksi internet terganggu.
- **Fitur Refresh Data**: Pengguna dapat memuat ulang data kapan saja melalui tombol *action* pada *AppBar*.

---

## 🛠️ Teknologi & Package

- **Framework**: [Flutter](https://flutter.dev/) (Material Design 3)
- **Bahasa Pemrograman**: [Dart](https://dart.dev/)
- **Package HTTP**: `http: ^1.2.0` (Untuk komunikasi data REST API)
- **Arsitektur Kode**: Clean Code / MVC Pattern (`models`, `services`, `views`)

---

## 📂 Struktur Proyek

```text
lib/
├── models/
│   └── meal_model.dart      # Model data untuk parsing JSON ke objek Dart
├── services/
│   └── api_service.dart     # Service untuk penanganan HTTP Request ke API
├── views/
│   └── home_screen.dart     # Antarmuka utama (Grid View & FutureBuilder)
└── main.dart                # Entry point aplikasi Flutter
