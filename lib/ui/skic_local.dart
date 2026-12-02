import 'product_links.dart';
import 'skic_catalog.dart';
import 'skin_labels.dart';

class RecommendedProduct {
  final String produk;
  final String brand;
  final String jenisProduk;
  final String bahanAktif;
  final String untukKulit;
  final String masalahKulit;
  final String ukuran;
  final int tahunRilis;
  final double skor;

  /// Foto produk dan link Shopee (kosong = pakai ikon / pencarian Shopee).
  final String? imageUrl;
  final String? shopeeUrl;

  const RecommendedProduct({
    required this.produk,
    required this.brand,
    required this.jenisProduk,
    required this.bahanAktif,
    required this.untukKulit,
    required this.masalahKulit,
    required this.ukuran,
    required this.tahunRilis,
    required this.skor,
    this.imageUrl,
    this.shopeeUrl,
  });
}

String? _kosongJadiNull(String? v) {
  final t = v?.trim();
  return (t == null || t.isEmpty) ? null : t;
}

class RecommendResult {
  final List<RecommendedProduct> items;
  final String? catatan;
  const RecommendResult(this.items, this.catatan);
}

/// Rekomendasi produk dari katalog SKIC langsung di aplikasi (tanpa backend).
/// Produk yang cocok dengan lebih banyak masalah kulit diurutkan lebih dulu,
/// maksimal 2 produk per jenis produk agar variatif.
RecommendResult recommendLocal(String skinType, List<String> problems, {int topK = 6}) {
  final skin = modelKey(skinType);
  final masalah = problems.map(modelKey).toSet();

  String? catatan;
  var rows = kSkicCatalog
      .where((r) => r.kulit == skin && masalah.contains(r.masalah))
      .toList();
  if (rows.isEmpty && masalah.isNotEmpty) {
    rows = kSkicCatalog.where((r) => masalah.contains(r.masalah)).toList();
    if (rows.isNotEmpty) {
      catatan =
          'Belum ada produk untuk kombinasi jenis kulit dan masalah ini, ditampilkan produk untuk masalah yang sama.';
    }
  }
  if (rows.isEmpty) {
    return RecommendResult([], 'Belum ada produk yang cocok.');
  }

  final byProduk = <String, List<CatalogRow>>{};
  for (final r in rows) {
    byProduk.putIfAbsent(r.produk, () => []).add(r);
  }

  final entries = byProduk.entries.toList();
  double scoreOf(List<CatalogRow> list) =>
      list.map((e) => e.masalah).toSet().length.toDouble();
  entries.sort((a, b) {
    final s = scoreOf(b.value).compareTo(scoreOf(a.value));
    if (s != 0) return s;
    final y = b.value.first.tahun.compareTo(a.value.first.tahun);
    if (y != 0) return y;
    return a.key.compareTo(b.key);
  });

  final hasil = <RecommendedProduct>[];
  final sisa = <RecommendedProduct>[];
  final perJenis = <String, int>{};
  for (final e in entries) {
    final r = e.value.first;
    final link = kProductLinks[r.produk];
    final item = RecommendedProduct(
      produk: r.produk,
      brand: r.brand,
      jenisProduk: r.jenis,
      bahanAktif: r.bahan,
      untukKulit: r.kulit,
      masalahKulit: e.value.map((x) => x.masalah).toSet().join(', '),
      ukuran: r.ukuran,
      tahunRilis: r.tahun,
      skor: scoreOf(e.value),
      imageUrl: _kosongJadiNull(link?.imageUrl),
      shopeeUrl: _kosongJadiNull(link?.shopeeUrl),
    );
    final n = perJenis[r.jenis] ?? 0;
    if (n < 2) {
      hasil.add(item);
      perJenis[r.jenis] = n + 1;
    } else {
      sisa.add(item);
    }
  }
  hasil.addAll(sisa);
  return RecommendResult(hasil.take(topK).toList(), catatan);
}
