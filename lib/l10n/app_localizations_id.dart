// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Perencana Muat Kotak';

  @override
  String get appDescription =>
      'Bandingkan orientasi sejajar 90° untuk melihat berapa banyak barang persegi panjang identik yang muat dalam kotak.';

  @override
  String get languageTooltip => 'Pilih bahasa';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get appearanceTooltip => 'Pilih tampilan';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Datar';

  @override
  String get appearanceSoft => 'Lembut';

  @override
  String get unitLabel => 'Satuan';

  @override
  String get millimetres => 'Milimeter (mm)';

  @override
  String get centimetres => 'Sentimeter (cm)';

  @override
  String get inches => 'Inci (in)';

  @override
  String get unitless => 'Tanpa satuan';

  @override
  String get boxDimensions => 'Dimensi kotak';

  @override
  String get itemDimensions => 'Dimensi barang';

  @override
  String get boxLength => 'Panjang kotak';

  @override
  String get boxWidth => 'Lebar kotak';

  @override
  String get boxHeight => 'Tinggi kotak';

  @override
  String get itemLength => 'Panjang barang';

  @override
  String get itemWidth => 'Lebar barang';

  @override
  String get itemHeight => 'Tinggi barang';

  @override
  String get calculateFit => 'Hitung kapasitas';

  @override
  String get reset => 'Atur ulang';

  @override
  String get errorRequired => 'Masukkan nilai';

  @override
  String get errorPositive => 'Masukkan angka positif';

  @override
  String get errorNumber => 'Masukkan angka yang valid';

  @override
  String get errorFinite => 'Masukkan angka terbatas';

  @override
  String get errorPrecision => 'Gunakan maksimal 3 angka desimal';

  @override
  String get errorLimit => 'Masukkan 1.000.000.000 atau kurang';

  @override
  String get resultsTitle => 'Hasil orientasi';

  @override
  String get bestFit => 'Susunan terbaik';

  @override
  String get orientation => 'Orientasi';

  @override
  String acrossLength(int count) {
    return 'Sepanjang sisi panjang: $count';
  }

  @override
  String acrossWidth(int count) {
    return 'Sepanjang sisi lebar: $count';
  }

  @override
  String layers(int count) {
    return 'Lapisan: $count';
  }

  @override
  String totalItems(String count) {
    return 'Total barang: $count';
  }

  @override
  String unusedLength(String value) {
    return 'Sisa panjang: $value';
  }

  @override
  String unusedWidth(String value) {
    return 'Sisa lebar: $value';
  }

  @override
  String unusedHeight(String value) {
    return 'Sisa tinggi: $value';
  }

  @override
  String get nothingFits => 'Tidak ada yang muat dengan dimensi tersebut';

  @override
  String get assumptionsTitle => 'Sebelum mengemas';

  @override
  String get assumptions =>
      'Menggunakan dimensi dalam kotak yang dapat dipakai dan barang persegi panjang kaku yang identik dalam kisi sejajar sederhana. Tidak mencakup rotasi miring, pemampatan, penyarangan, sekat, bantalan, ketebalan dinding, batas beban, atau ukuran barang campuran.';

  @override
  String get helpTooltip => 'Bantuan & Panduan';

  @override
  String get helpTitle => 'Panduan Perencana Muatan Kotak';

  @override
  String get helpProblemSolvedTitle => 'Masalah yang Diatasi';

  @override
  String get helpProblemSolvedContent =>
      'Menghitung berapa banyak barang persegi panjang yang identik muat di dalam kotak persegi panjang jika semuanya diletakkan dengan arah yang sama dalam kisi lurus. Setiap orientasi 90° barang dicoba lalu diurutkan berdasarkan total barang.';

  @override
  String get helpHowToUseTitle => 'Cara Penggunaan';

  @override
  String get helpHowToUseContent =>
      'Pilih satuan jika perlu, masukkan panjang, lebar, dan tinggi kotak serta barang, lalu ketuk Hitung kapasitas. Gunakan satuan yang sama untuk keenam nilai. Atur ulang menghapus nilai, hasil, dan satuan.';

  @override
  String get helpReadingResultsTitle => 'Membaca Hasil';

  @override
  String get helpReadingResultsContent =>
      'Hasil orientasi menampilkan setiap orientasi barang yang berbeda sebagai panjang × lebar × tinggi, dengan Susunan terbaik di urutan pertama. Setiap kartu menunjukkan Sepanjang sisi panjang, Sepanjang sisi lebar, Lapisan, Total barang, serta sisa panjang, lebar, dan tinggi di dalam kotak. Jika tidak ada orientasi yang memuat satu barang pun, muncul pemberitahuan bahwa tidak ada yang muat.';

  @override
  String get helpExampleTitle => 'Contoh';

  @override
  String get helpExampleContent =>
      'Kotak 100 × 60 × 40 cm, barang 30 × 20 × 10 cm.\nSusunan terbaik: 20 × 30 × 10 — Sepanjang sisi panjang: 5, Sepanjang sisi lebar: 2, Lapisan: 4, Total barang: 40. Sisa panjang, lebar, dan tinggi semuanya 0 cm. Orientasi 30 × 20 × 10 hanya memuat 36.';

  @override
  String get helpLimitsTitle => 'Validasi & Batasan';

  @override
  String get helpLimitsContent =>
      'Keenam nilai wajib diisi. Setiap nilai harus berupa angka positif hingga 1.000.000.000 dengan paling banyak 3 angka desimal. Gunakan koma untuk desimal, misalnya 8,5. Jangan memakai pemisah ribuan: ketik 1000, bukan 1.000 atau 1 000, dan jangan mencampur titik dengan koma. Barang dianggap kaku dan identik, semuanya dengan orientasi yang sama dalam kisi lurus: tanpa orientasi campuran atau miring, bantalan, ketebalan dinding, berat, atau kerapuhan. Satuan hanya menjadi label hasil; nilai tidak dikonversi.';

  @override
  String get helpDataAndPrivacyTitle => 'Data Lokal & Iklan';

  @override
  String get helpDataAndPrivacyContent =>
      'Perhitungan dilakukan di perangkat Anda dan aplikasi tidak mengirim apa pun dengan sendirinya. Dimensi dan hasil hanya keluar dari perangkat jika Anda mengetuk “Salin hasil” atau “Bagikan hasil” dan memilih sendiri tempat menempel atau mengirimnya. Dimensi, satuan, dan hasil terakhir disimpan di perangkat ini dan dipulihkan saat berikutnya; Atur ulang menghapusnya. Pilihan bahasa dan tampilan juga disimpan di perangkat. Iklan banner standar tampil di bagian bawah layar dan memerlukan koneksi internet.';

  @override
  String get adPrivacyOptions => 'Opsi privasi iklan';

  @override
  String get adPrivacyError => 'Opsi privasi tidak tersedia. Coba lagi nanti.';

  @override
  String get copyResultTooltip => 'Salin hasil';

  @override
  String get shareResultTooltip => 'Bagikan hasil';

  @override
  String get resultCopied => 'Hasil disalin';

  @override
  String get tryExample => 'Coba contoh';

  @override
  String summaryBox(String value) {
    return 'Dimensi kotak: $value';
  }

  @override
  String summaryItem(String value) {
    return 'Dimensi barang: $value';
  }

  @override
  String summaryBestFit(String value) {
    return 'Susunan terbaik: $value';
  }
}
