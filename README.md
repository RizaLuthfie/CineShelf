<p align="center">
  <img src="docs/images/banner.png" alt="Banner CineShelf" width="100%">
</p>

# CineShelf

Aplikasi Android berbasis Flutter untuk menjelajahi katalog film dari TMDB dan menyimpan film yang ingin ditonton ke Daftar Tonton.

<p>
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Android-3DDC84?logo=android&logoColor=white" alt="Android">
</p>

## Fitur Utama

- **Kategori film**: Populer, Rating Tertinggi, dan Sedang Tayang (data rilis bioskop Indonesia dari TMDB).
- **Filter genre**: baris chip genre dengan nama berbahasa Indonesia.
- **Pencarian**: cari film berdasarkan judul dengan debounce 500 ms agar tidak membanjiri request.
- **Scroll tak terbatas**: halaman berikutnya dimuat otomatis saat mendekati ujung daftar.
- **Detail film**: poster, tahun, rating, genre, dan sinopsis. Sinopsis memakai bahasa Indonesia bila tersedia di TMDB, bahasa Inggris bila tidak.
- **Sutradara dan pemeran**: nama sutradara serta daftar pemeran beserta foto dan nama karakter.
- **Film Acak**: tombol "Acak" membuka bottom sheet pratinjau film acak, lengkap dengan tombol "Acak Lagi" dan "Lihat Detail".
- **Daftar Tonton**: simpan film secara lokal dengan sqflite, tandai sebagai sudah ditonton, dan hapus kapan saja. Data tersimpan ikut diperbarui saat Detail film dibuka.

## Screenshot

<table>
  <tr>
    <td align="center"><img src="docs/images/1_beranda.png" width="200" alt="Beranda"><br>Beranda</td>
    <td align="center"><img src="docs/images/2_detail.png" width="200" alt="Detail film"><br>Detail film</td>
    <td align="center"><img src="docs/images/3_detail_pemeran.png" width="200" alt="Sutradara dan pemeran"><br>Sutradara dan pemeran</td>
    <td align="center"><img src="docs/images/4_film_acak.png" width="200" alt="Film Acak"><br>Film Acak</td>
  </tr>
  <tr>
    <td align="center"><img src="docs/images/5_daftar_tonton.png" width="200" alt="Daftar Tonton"><br>Daftar Tonton</td>
    <td align="center"><img src="docs/images/6_genre.png" width="200" alt="Filter genre"><br>Filter genre</td>
    <td align="center"><img src="docs/images/7_tentang.png" width="200" alt="Tentang"><br>Tentang</td>
    <td></td>
  </tr>
</table>

## Teknologi

| Teknologi | Kegunaan |
| --- | --- |
| [Flutter](https://flutter.dev) & [Dart](https://dart.dev) | Framework dan bahasa pemrograman |
| [http](https://pub.dev/packages/http) | Request ke TMDB API |
| [sqflite](https://pub.dev/packages/sqflite) | Database lokal untuk Daftar Tonton |
| [path](https://pub.dev/packages/path) | Menyusun path file database |
| [flutter_svg](https://pub.dev/packages/flutter_svg) | Menampilkan logo TMDB (SVG) |
| [TMDB API](https://developer.themoviedb.org) | Sumber data film, genre, dan pemeran |

## Struktur Folder

```
lib/
├── config/      # api_config.example.dart (template token TMDB)
├── constants/   # warna aplikasi
├── models/      # Movie, Genre, CastMember
├── routes/      # named routes
├── screens/     # Main, Beranda, Detail, Daftar Tonton, Tentang
├── services/    # MovieService (TMDB) dan WatchlistService (sqflite)
├── widgets/     # MovieCard, PosterImage, CastCard, bottom sheet Film Acak
└── main.dart
```

Layar tidak memanggil http atau database secara langsung; semua data lewat service.

## Cara Menjalankan

1. Clone repositori:

   ```bash
   git clone https://github.com/RizaLuthfie/CineShelf.git
   cd CineShelf
   ```

2. Salin file konfigurasi contoh:

   ```bash
   cp lib/config/api_config.example.dart lib/config/api_config.dart
   ```

3. Buka `lib/config/api_config.dart` lalu isi `tmdbReadAccessToken` dengan **Read Access Token TMDB milik sendiri** (didapat dari [pengaturan API akun TMDB](https://www.themoviedb.org/settings/api)).

   > ⚠️ `lib/config/api_config.dart` sudah ada di `.gitignore` dan **tidak boleh di-commit**. Jangan pernah membagikan token di repositori, issue, atau chat.

4. Ambil dependensi dan jalankan aplikasi:

   ```bash
   flutter pub get
   flutter run
   ```

## Kebijakan Privasi

Baca kebijakan privasi CineShelf di [https://rizaluthfie.github.io/CineShelf/privacy-policy.html](https://rizaluthfie.github.io/CineShelf/privacy-policy.html).

## Atribusi TMDB

<a href="https://www.themoviedb.org"><img src="assets/images/tmdb_logo.svg" alt="Logo TMDB" width="120"></a>

This product uses the TMDB API but is not endorsed or certified by TMDB.

Data film disediakan oleh [The Movie Database (TMDB)](https://www.themoviedb.org).

## Pembuat

**Riza Luthfie Rusmana**<br>
Informatika, Institut Teknologi Kalimantan
