import 'package:flutter/material.dart';

/// Label hasil scan. Nilai tampilan di aplikasi vs kunci yang dipakai model (SKIC/Celestia).

const List<String> kSkinTypes = ['Berminyak', 'Kering', 'Normal', 'Sensitif'];

const List<String> kSkinProblems = [
  'Flek hitam',
  'Berjerawat',
  'Bekas jerawat',
  'Penuaan',
  'Dehidrasi',
  'Kusam',
  'Iritasi',
  'Pori besar',
];

/// Tampilan -> kunci model, mis. "Berjerawat" -> "jerawat", "Pori besar" -> "pori besar".
String modelKey(String display) =>
    display == 'Berjerawat' ? 'jerawat' : display.toLowerCase();

/// Kunci model -> tampilan, mis. "jerawat" -> "Berjerawat".
String displayLabel(String key) {
  if (key == 'jerawat') return 'Berjerawat';
  if (key.isEmpty) return key;
  return key[0].toUpperCase() + key.substring(1);
}

const Map<String, String> kSkinTypeDescription = {
  'Berminyak': 'Produksi minyak cenderung berlebih, terutama di area T-zone.',
  'Kering': 'Kulit kurang minyak dan kelembapan, sering terasa kencang.',
  'Normal': 'Kulit relatif seimbang, tidak terlalu berminyak maupun kering.',
  'Sensitif': 'Kulit mudah bereaksi, misalnya kemerahan atau perih.',
};

class ProblemInfo {
  final IconData icon;
  final String desc;
  const ProblemInfo(this.icon, this.desc);
}

const Map<String, ProblemInfo> kProblemInfo = {
  'Flek hitam': ProblemInfo(Icons.contrast_rounded, 'Bercak gelap akibat pigmentasi'),
  'Berjerawat': ProblemInfo(Icons.blur_on_rounded, 'Ada jerawat atau komedo aktif'),
  'Bekas jerawat': ProblemInfo(Icons.healing_rounded, 'Noda atau tekstur sisa jerawat'),
  'Penuaan': ProblemInfo(Icons.hourglass_bottom_rounded, 'Garis halus dan kulit kurang kenyal'),
  'Dehidrasi': ProblemInfo(Icons.water_drop_outlined, 'Kulit kekurangan air'),
  'Kusam': ProblemInfo(Icons.wb_cloudy_outlined, 'Kulit tampak kurang cerah'),
  'Iritasi': ProblemInfo(Icons.local_fire_department_outlined, 'Kemerahan atau rasa perih'),
  'Pori besar': ProblemInfo(Icons.grain_rounded, 'Pori tampak membesar'),
};
