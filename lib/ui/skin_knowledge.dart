/// Konten edukasi (bukan diagnosis medis). Bahan aktif mengikuti 16 bahan di katalog SKIC.

class IngredientInfo {
  final String name;
  final String benefit;
  final String note;
  const IngredientInfo(this.name, this.benefit, this.note);
}

const _niacinamide = IngredientInfo('Niacinamide',
    'Membantu mengontrol minyak dan meratakan warna kulit', 'Mulai bertahap, uji di area kecil dulu.');
const _salicylic = IngredientInfo('Salicylic acid',
    'Membantu membersihkan pori dan komedo', 'Bisa membuat kulit kering. Pakai bertahap dan gunakan tabir surya.');
const _zinc = IngredientInfo('Zinc PCA',
    'Membantu mengontrol minyak berlebih', 'Biasanya ditoleransi baik, tetap uji di area kecil.');
const _teaTree = IngredientInfo('Tea tree',
    'Membantu menenangkan jerawat ringan', 'Bisa memicu iritasi pada kulit sensitif.');
const _vitC = IngredientInfo('Vitamin C',
    'Antioksidan yang membantu mencerahkan kulit', 'Sebaiknya dipakai pagi hari bersama tabir surya.');
const _arbutin = IngredientInfo('Alpha arbutin',
    'Membantu menyamarkan noda gelap', 'Hasil butuh waktu, tabir surya tetap wajib.');
const _licorice = IngredientInfo('Licorice extract',
    'Membantu mencerahkan dan menenangkan kulit', 'Uji di area kecil bila kulit sensitif.');
const _centella = IngredientInfo('Centella asiatica',
    'Membantu menenangkan kulit yang iritasi', 'Umumnya lembut, cocok untuk kulit sensitif.');
const _peptides = IngredientInfo('Peptides',
    'Mendukung kekenyalan dan tampilan kulit yang lebih halus', 'Cocok dipakai rutin bersama pelembab.');
const _hyaluronic = IngredientInfo('Hyaluronic acid',
    'Membantu menjaga kelembapan kulit', 'Pakai di kulit yang masih lembap lalu tutup dengan pelembab.');
const _ceramide = IngredientInfo('Ceramide',
    'Membantu memperkuat skin barrier', 'Umumnya aman untuk semua jenis kulit.');
const _aloe = IngredientInfo('Aloe vera',
    'Membantu melembapkan dan menenangkan kulit', 'Pastikan tidak ada alergi sebelum dipakai.');
const _lactic = IngredientInfo('Lactic acid',
    'Eksfoliasi lembut untuk mengangkat sel kulit mati', 'Batasi 1–2 kali seminggu dan pakai tabir surya.');
const _glycolic = IngredientInfo('Glycolic acid',
    'Eksfoliasi untuk kulit kusam dan tekstur tidak rata', 'Cukup kuat, mulai dari konsentrasi rendah.');

const List<IngredientInfo> kAllIngredients = [
  _niacinamide, _salicylic, _zinc, _teaTree, _vitC, _arbutin, _licorice,
  _centella, _peptides, _hyaluronic, _ceramide, _aloe, _lactic, _glycolic,
];

const Map<String, List<IngredientInfo>> _byProblem = {
  'Berjerawat': [_salicylic, _niacinamide, _zinc, _teaTree],
  'Bekas jerawat': [_niacinamide, _vitC, _arbutin, _centella],
  'Penuaan': [_peptides, _vitC, _hyaluronic],
  'Dehidrasi': [_hyaluronic, _ceramide, _aloe],
  'Kusam': [_vitC, _lactic, _glycolic],
  'Iritasi': [_centella, _ceramide, _aloe],
  'Pori besar': [_niacinamide, _salicylic, _zinc],
  'Flek hitam': [_arbutin, _vitC, _licorice, _niacinamide],
};

const Map<String, List<IngredientInfo>> _bySkinType = {
  'Berminyak': [_niacinamide, _zinc],
  'Kering': [_hyaluronic, _ceramide],
  'Sensitif': [_centella],
};

List<IngredientInfo> ingredientsFor(String skinType, List<String> problems) {
  final result = <IngredientInfo>[];
  void add(List<IngredientInfo>? list) {
    if (list == null) return;
    for (final item in list) {
      if (!result.any((r) => r.name == item.name)) result.add(item);
    }
  }

  for (final p in problems) {
    add(_byProblem[p]);
  }
  add(_bySkinType[skinType]);
  if (result.isEmpty) add([_niacinamide, _hyaluronic]);
  return result.take(5).toList();
}

/// Catatan singkat sesuai usia. Null bila usia belum diketahui.
String? ageNote(int? age) {
  if (age == null) return null;
  if (age < 18) {
    return 'Pilih bahan yang lembut. Hindari asam kuat dan bahan anti-penuaan kecuali disarankan dokter kulit.';
  }
  if (age < 25) {
    return 'Fokus pada pembersih lembut, pelembab, dan tabir surya tiap hari. Coba bahan aktif satu per satu.';
  }
  if (age < 35) {
    return 'Antioksidan seperti vitamin C di pagi hari bisa dipertimbangkan. Tabir surya tetap wajib.';
  }
  return 'Kulit cenderung butuh hidrasi lebih. Pelembab yang lebih kaya dan bahan seperti peptides bisa dipertimbangkan.';
}
