# KosFinder Mini

Aplikasi katalog daftar kos sederhana berbasis Flutter (tanpa backend dan tanpa package tambahan) yang dikembangkan menggunakan alur *AI-assisted development* bersama GitHub Copilot.

## Identitas Mahasiswa
- **Nama:** Gede Febrian Andrian
- **NIM:** 2415051009
- **Mata Kuliah:** Pemrograman Mobile

## Fitur Utama
- Menampilkan 6 data kos dummy (nama kos, lokasi, dan harga per bulan).
- Pencarian nama kos secara *real-time* dan *case-insensitive*.
- Tampilan *empty state* (`Kos tidak ditemukan`) saat kata kunci tidak cocok.
- Tombol favorit (ikon hati) interaktif pada setiap kartu kos menggunakan state lokal (`setState`).

## Cara Menjalankan Project
1. Pastikan Flutter SDK sudah terpasang (`flutter --version`).
2. Jalankan perintah berikut pada terminal di dalam folder project:
   ```bash
   flutter pub get
   flutter run -d chrome