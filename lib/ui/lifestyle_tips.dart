import 'package:flutter/material.dart';

/// Tips gaya hidup berbasis aturan (bukan model ML): dipilih dari jenis kulit
/// dan masalah kulit hasil scan. Bersifat edukasi, bukan diagnosis medis.
/// Sebaiknya isi dicek lagi dengan sumber dermatologi / dosen sebelum dipublikasikan.

enum TipKind { tidur, makan }

class LifestyleTip {
  final IconData icon;
  final String title;
  final String text;
  const LifestyleTip(this.icon, this.title, this.text);
}

// ---------------- TIDUR ----------------

const _tidurUmum = [
  LifestyleTip(Icons.bedtime_outlined, 'Tidur 7–9 jam',
      'Orang dewasa umumnya dianjurkan tidur 7–9 jam per malam. Malam hari adalah waktu tubuh memperbaiki diri, termasuk kulit.'),
  LifestyleTip(Icons.schedule_rounded, 'Jam tidur teratur',
      'Usahakan tidur dan bangun di jam yang hampir sama setiap hari, termasuk akhir pekan.'),
  LifestyleTip(Icons.phone_android_outlined, 'Kurangi layar sebelum tidur',
      'Jauhkan ponsel sekitar 30–60 menit sebelum tidur agar lebih mudah terlelap.'),
];

const Map<String, List<LifestyleTip>> _tidurByProblem = {
  'Berjerawat': [
    LifestyleTip(Icons.psychology_alt_outlined, 'Kelola stres dan kurang tidur',
        'Kurang tidur dan stres dapat dikaitkan dengan jerawat yang lebih mudah kambuh pada sebagian orang. Cobalah rutinitas santai sebelum tidur.'),
    LifestyleTip(Icons.cleaning_services_outlined, 'Ganti sarung bantal rutin',
        'Ganti sarung bantal sekitar 1–2 kali seminggu agar minyak dan kotoran tidak menumpuk.'),
  ],
  'Bekas jerawat': [
    LifestyleTip(Icons.front_hand_outlined, 'Jangan sentuh atau pencet bekas jerawat',
        'Tidur cukup mendukung pemulihan kulit. Hindari menyentuh area bekas jerawat sebelum tidur dan pakai pelembab.'),
  ],
  'Penuaan': [
    LifestyleTip(Icons.nightlight_outlined, 'Tidur cukup untuk pemulihan kulit',
        'Malam hari adalah waktu kulit memperbaiki diri. Rutinitas malam yang konsisten dengan pelembab membantu menjaga kulit.'),
  ],
  'Dehidrasi': [
    LifestyleTip(Icons.opacity_outlined, 'Pelembab malam dan ruangan tidak terlalu kering',
        'Pakai pelembab atau hyaluronic acid setelah cuci wajah. Hindari AC yang terlalu dingin menghadap wajah.'),
  ],
  'Kusam': [
    LifestyleTip(Icons.nightlight_outlined, 'Beri kulit waktu memperbarui diri',
        'Tidur cukup membantu kulit tampak lebih segar. Kulit yang kurang istirahat cenderung terlihat lelah dan kusam.'),
  ],
  'Iritasi': [
    LifestyleTip(Icons.spa_outlined, 'Sederhanakan rutinitas malam',
        'Saat kulit iritasi, kurangi produk aktif dan pakai pembersih lembut serta pelembab yang menenangkan. Pilih sarung bantal katun.'),
  ],
  'Pori besar': [
    LifestyleTip(Icons.spa_outlined, 'Bersihkan wajah sebelum tidur',
        'Minyak, debu, dan tabir surya yang tertinggal bisa menumpuk di pori. Cuci wajah dengan lembut sebelum tidur.'),
  ],
  'Flek hitam': [
    LifestyleTip(Icons.wb_sunny_outlined, 'Tabir surya tetap yang utama',
        'Flek hitam paling dipengaruhi paparan matahari. Tidur cukup mendukung kulit, tetapi tidak menggantikan tabir surya di pagi hari.'),
  ],
};

const Map<String, List<LifestyleTip>> _tidurBySkin = {
  'Berminyak': [
    LifestyleTip(Icons.schedule_rounded, 'Jaga jadwal tidur stabil',
        'Pola tidur yang teratur membantu tubuh dan kulit lebih seimbang. Cuci wajah sebelum tidur agar minyak berlebih tidak menempel di bantal.'),
  ],
  'Kering': [
    LifestyleTip(Icons.opacity_outlined, 'Pelembab malam dan udara tidak terlalu kering',
        'Pakai pelembab sebelum tidur. Hindari AC yang terlalu dingin menghadap wajah karena udara kering dapat membuat kulit makin kering.'),
  ],
  'Sensitif': [
    LifestyleTip(Icons.king_bed_outlined, 'Pilih sarung bantal lembut',
        'Bahan katun yang lembut dan dicuci rutin lebih nyaman untuk kulit sensitif. Hindari mencoba produk baru tepat sebelum tidur.'),
  ],
  'Normal': [
    LifestyleTip(Icons.favorite_border_rounded, 'Pertahankan kebiasaan baik',
        'Kulitmu relatif seimbang. Jaga tidur cukup dan rutinitas malam yang konsisten.'),
  ],
};

// ---------------- MAKAN ----------------

const _makanUmum = [
  LifestyleTip(Icons.local_drink_outlined, 'Cukupi air putih',
      'Kebanyakan orang dewasa membutuhkan sekitar 1,5–2 liter cairan per hari, tergantung aktivitas dan cuaca.'),
  LifestyleTip(Icons.eco_outlined, 'Perbanyak sayur dan buah',
      'Sayur dan buah berwarna menyediakan vitamin dan antioksidan yang mendukung kesehatan umum, termasuk kulit.'),
  LifestyleTip(Icons.restaurant_menu_rounded, 'Pola makan seimbang',
      'Padukan karbohidrat, protein, lemak sehat, serta serat di setiap waktu makan.'),
];

const Map<String, List<LifestyleTip>> _makanByProblem = {
  'Berjerawat': [
    LifestyleTip(Icons.cake_outlined, 'Batasi gula dan minuman manis',
        'Makanan bergula dan indeks glikemik tinggi dapat dikaitkan dengan jerawat yang lebih mudah muncul pada sebagian orang. Coba kurangi dan perhatikan perubahan kulitmu.'),
    LifestyleTip(Icons.edit_note_rounded, 'Catat respons kulit terhadap susu',
        'Pada sebagian orang, produk susu dikaitkan dengan jerawat. Responsnya berbeda tiap orang, jadi catat apakah kulitmu memburuk setelah mengonsumsinya.'),
  ],
  'Bekas jerawat': [
    LifestyleTip(Icons.set_meal_outlined, 'Cukupi protein dan buah',
        'Nutrisi seimbang, termasuk protein dan vitamin C dari buah, mendukung proses pemulihan kulit.'),
  ],
  'Penuaan': [
    LifestyleTip(Icons.eco_outlined, 'Antioksidan dan lemak sehat',
        'Buah, sayur, ikan, dan kacang-kacangan mendukung kesehatan kulit secara umum. Tetap lindungi kulit dari matahari.'),
  ],
  'Dehidrasi': [
    LifestyleTip(Icons.local_drink_outlined, 'Tambah cairan dan makanan berair',
        'Selain air putih, buah berair seperti semangka dan mentimun membantu memenuhi kebutuhan cairan.'),
  ],
  'Kusam': [
    LifestyleTip(Icons.eco_outlined, 'Utamakan buah dan sayur berwarna',
        'Sumber vitamin C dan antioksidan, seperti jeruk, tomat, wortel, dan sayur hijau, mendukung tampilan kulit yang lebih segar.'),
  ],
  'Iritasi': [
    LifestyleTip(Icons.edit_note_rounded, 'Perhatikan makanan pemicu',
        'Jika kulit memerah setelah makanan tertentu, misalnya yang sangat pedas, catat dan kurangi bila memang terasa memicu.'),
  ],
  'Pori besar': [
    LifestyleTip(Icons.no_food_outlined, 'Kurangi gorengan berlebihan',
        'Makanan berminyak belum terbukti langsung membuat pori membesar, tetapi pola makan seimbang tetap mendukung kulit yang sehat.'),
  ],
  'Flek hitam': [
    LifestyleTip(Icons.wb_sunny_outlined, 'Makanan hanya pendukung',
        'Antioksidan dari makanan membantu secara umum, tetapi flek hitam paling dipengaruhi sinar matahari. Tetap pakai tabir surya.'),
  ],
};

const Map<String, List<LifestyleTip>> _makanBySkin = {
  'Berminyak': [
    LifestyleTip(Icons.rice_bowl_outlined, 'Pilih karbohidrat kompleks',
        'Nasi merah, oat, dan umbi-umbian lebih baik dibanding makanan manis olahan.'),
  ],
  'Kering': [
    LifestyleTip(Icons.set_meal_outlined, 'Cukupi cairan dan lemak sehat',
        'Ikan, alpukat, dan kacang-kacangan menyediakan lemak sehat. Jangan lupa air putih yang cukup.'),
  ],
  'Sensitif': [
    LifestyleTip(Icons.edit_note_rounded, 'Catat pemicu kemerahan',
        'Jika kulit memerah setelah makanan tertentu, catat dan kurangi bila memang terasa memicu.'),
  ],
  'Normal': [
    LifestyleTip(Icons.favorite_border_rounded, 'Pertahankan kebiasaan baik',
        'Pola makan beragam dan cukup minum sudah baik untuk kulit yang seimbang.'),
  ],
};

List<LifestyleTip> lifestyleTips(
  TipKind kind,
  String? skinType,
  List<String> problems,
) {
  final byProblem = kind == TipKind.tidur ? _tidurByProblem : _makanByProblem;
  final bySkin = kind == TipKind.tidur ? _tidurBySkin : _makanBySkin;
  final umum = kind == TipKind.tidur ? _tidurUmum : _makanUmum;

  final result = <LifestyleTip>[];
  void add(List<LifestyleTip>? list) {
    if (list == null) return;
    for (final t in list) {
      if (!result.any((r) => r.title == t.title)) result.add(t);
    }
  }

  for (final p in problems) {
    add(byProblem[p]);
  }
  if (skinType != null) add(bySkin[skinType]);
  if (result.length < 3) add(umum);
  return result.take(6).toList();
}
