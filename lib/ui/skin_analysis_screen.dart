import 'package:flutter/material.dart';
import 'app_session.dart';
import 'skin_knowledge.dart';
import 'skin_labels.dart';
import 'app_theme.dart';
import 'care_guide_screen.dart';
import 'product_recommendation_screen.dart';

class SkinAnalysisScreen extends StatefulWidget {
  /// Scan baru: usia dan foto dari layar kamera.
  final int? age;
  final String? imagePath;

  /// Jika diisi, layar hanya menampilkan scan lama (dari Riwayat/Beranda).
  final ScanRecord? record;

  SkinAnalysisScreen({super.key, this.age, this.imagePath, this.record});

  @override
  State<SkinAnalysisScreen> createState() => _SkinAnalysisScreenState();
}

class _SkinAnalysisScreenState extends State<SkinAnalysisScreen> {
  // CONTOH hasil, sampai model computer vision (jenis dan masalah kulit) tersambung.
  // Dibuat bergantian tiap scan supaya Riwayat dan Before–After bisa dicoba.
  static const List<List<Object>> _samples = [
    ['Berminyak', ['Berjerawat', 'Pori besar']],
    ['Berminyak', ['Pori besar']],
    ['Normal', ['Kusam', 'Dehidrasi']],
    ['Sensitif', ['Iritasi']],
  ];

  late final ScanRecord _record;

  @override
  void initState() {
    super.initState();
    if (widget.record != null) {
      _record = widget.record!;
    } else {
      final sample = _samples[AppSession.instance.scans.length % _samples.length];
      _record = AppSession.instance.addScan(
        skinType: sample[0] as String,
        problems: List<String>.from(sample[1] as List),
        age: widget.age,
        imagePath: widget.imagePath,
      );
    }
  }

  Widget _buildHero() {
    final thumb = Container(
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
      child: ScanThumb(imagePath: _record.imagePath, size: 76, radius: 21),
    );
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: kBrandGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppShadows.lift,
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    thumb,
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('JENIS KULIT',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                  color: Colors.white.withValues(alpha: 0.8))),
                          SizedBox(height: 2),
                          Text(_record.skinType,
                              style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14),
                Text(kSkinTypeDescription[_record.skinType] ?? '',
                    style: TextStyle(
                        fontSize: 13,
                        height: 1.45,
                        color: Colors.white.withValues(alpha: 0.92))),
                SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Pill(formatTanggal(_record.date),
                        icon: Icons.event_rounded,
                        background: Colors.white.withValues(alpha: 0.22),
                        foreground: Colors.white),
                    if (_record.age != null)
                      Pill('Usia ${_record.age} th',
                          icon: Icons.cake_outlined,
                          background: Colors.white.withValues(alpha: 0.22),
                          foreground: Colors.white),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _problemTile(String name, double width) {
    final info = kProblemInfo[name];
    return SizedBox(
      width: width,
      child: SoftCard(
        radius: 22,
        padding: EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: kHeroGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(info?.icon ?? Icons.circle_outlined,
                  color: AppColors.coralDark, size: 21),
            ),
            SizedBox(height: 10),
            Text(name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
            SizedBox(height: 3),
            Text(info?.desc ?? '',
                style: TextStyle(fontSize: 11.5, color: AppColors.inkSoft, height: 1.35)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ingredients = ingredientsFor(_record.skinType, _record.problems);
    final note = ageNote(_record.age);
    final isNew = widget.record == null;
    final tileWidth = (MediaQuery.of(context).size.width - 48 - 12) / 2;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeader(
                title: 'Hasil analisis kulit',
                subtitle: isNew
                    ? 'Hasil dari scan terbaru kamu.'
                    : 'Scan tanggal ${formatTanggal(_record.date)}',
              ),
              SizedBox(height: 22),
              _buildHero(),
              SizedBox(height: 20),
              Text('Masalah kulit terdeteksi',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              SizedBox(height: 12),
              if (_record.problems.isEmpty)
                SoftCard(
                  radius: 22,
                  color: AppColors.sageSoft,
                  child: Row(
                    children: [
                      Icon(Icons.check_circle_rounded, color: AppColors.sage),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text('Tidak ada masalah kulit terdeteksi.',
                            style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.sage)),
                      ),
                    ],
                  ),
                )
              else
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    for (final p in _record.problems) _problemTile(p, tileWidth),
                  ],
                ),
              SizedBox(height: 16),
              SoftCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionLabel('Bahan aktif yang relevan'),
                    SizedBox(height: 14),
                    for (int i = 0; i < ingredients.length; i++) ...[
                      if (i > 0) Divider(height: 22, color: AppColors.line),
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppColors.coral,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(ingredients[i].name,
                                    style: TextStyle(
                                        fontSize: 14, fontWeight: FontWeight.w800)),
                                SizedBox(height: 2),
                                Text(ingredients[i].benefit,
                                    style: TextStyle(
                                        fontSize: 12, color: AppColors.inkSoft)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (note != null) ...[
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.blush,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.cake_outlined, color: AppColors.coral, size: 20),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Catatan untuk usia ${_record.age} tahun',
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.coralDark)),
                            SizedBox(height: 4),
                            Text(note,
                                style: TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.coralDark,
                                    height: 1.45)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              SizedBox(height: 14),
              Text(
                'Hasil bersifat indikasi dan edukasi, bukan diagnosis medis. Konsultasikan ke dokter kulit bila perlu.',
                style: TextStyle(fontSize: 11, color: Colors.black45, height: 1.4),
              ),
              SizedBox(height: 24),
              PrimaryButton(
                label: 'Lihat rekomendasi produk',
                icon: Icons.shopping_bag_outlined,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ProductRecommendationScreen(record: _record)),
                ),
              ),
              SizedBox(height: 12),
              SecondaryButton(
                label: 'Lihat panduan perawatan',
                icon: Icons.spa_outlined,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CareGuideScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
