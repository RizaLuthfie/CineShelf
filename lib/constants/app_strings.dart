class AppStrings {
  static const String appName = 'CineShelf';

  static const String tabHome = 'Beranda';
  static const String tabWatchlist = 'Daftar Tonton';

  static const String retry = 'Coba lagi';
  static const String loadFailed = 'Gagal memuat data';
  static const String loadFailedNoConnection =
      'Gagal memuat data: tidak ada koneksi';
  static const String loadMoreFailed = 'Gagal memuat film berikutnya';
  static const String moviesEmpty = 'Film tidak ditemukan';

  static const String searchHint = 'Cari film...';
  static const String categoryPopular = 'Populer';
  static const String categoryTopRated = 'Rating Tertinggi';
  static const String categoryNowPlaying = 'Sedang Tayang';
  static const String nowPlayingNote =
      'Data TMDB (Indonesia), bisa beda dengan jadwal bioskop';

  static const String randomMovie = 'Film acak';
  static const String randomMovieButton = 'Acak';
  static const String randomMovieAgain = 'Acak Lagi';
  static const String randomMovieEmpty = 'Film acak tidak ditemukan';
  static const String randomMovieFailed = 'Gagal memuat film acak';
  static const String viewDetail = 'Lihat Detail';

  static const String detailTitle = 'Detail Film';
  static const String detailLoadFailed = 'Gagal memuat detail film';
  static const String synopsisTitle = 'Sinopsis';
  static const String synopsisEmpty = 'Sinopsis belum tersedia.';
  static const String castTitle = 'Pemeran';
  static const String yearUnknown = 'TBA';
  static const String ratingEmpty = 'Belum dinilai';

  static const String addToWatchlist = 'Tambah ke Daftar Tonton';
  static const String removeFromWatchlist = 'Hapus dari Daftar Tonton';
  static const String watchlistAdded = 'Ditambahkan ke daftar tonton';
  static const String watchlistRemoved = 'Dihapus dari daftar tonton';
  static const String watchlistUpdateFailed = 'Gagal memperbarui daftar tonton';
  static const String watchlistLoadFailed = 'Gagal memuat daftar tonton';
  static const String watchlistEmpty = 'Daftar tontonmu masih kosong';
  static const String watched = 'Sudah ditonton';

  static const String aboutTitle = 'Tentang Aplikasi';
  static const String appVersion = 'Versi 1.0.0';
  static const String aboutDescription =
      'Aplikasi katalog film untuk melihat film populer, mencari film, '
      'dan menyimpan film ke daftar tonton.';
  static const String aboutAuthor = 'Dibuat oleh Riza Luthfie Rusmana';
  static const String tmdbAttribution =
      'This product uses the TMDB API but is not endorsed or certified by TMDB.';
  static const String tmdbDataSource =
      'Data film dan poster disediakan oleh TMDB.';
  static const String adultContentNote =
      'Sebagian film dapat memuat materi untuk dewasa.';

  static String ratingOutOfTen(String rating) => '$rating / 10';

  static String loadFailedStatus(int statusCode) =>
      'Gagal memuat data: status $statusCode';

  static String director(String name) => 'Sutradara: $name';

  static String removedFromWatchlist(String title) =>
      '$title dihapus dari daftar tonton';
}
