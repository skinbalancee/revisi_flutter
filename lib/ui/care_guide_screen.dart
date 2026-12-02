import 'package:flutter/material.dart';
import 'app_session.dart';
import 'skin_knowledge.dart';
import 'app_theme.dart';

class _Treatment {
  final String title;
  final IconData icon;
  final String purpose;
  final String frequency;
  final List<String> steps;
  final String caution;
  final Set<String> matches; // jenis kulit / masalah kulit yang cocok
  final bool invasive; // perlu kehati-hatian untuk usia < 18

  const _Treatment({
    required this.title,
    required this.icon,
    required this.purpose,
    required this.frequency,
    required this.steps,
    required this.caution,
    this.matches = const {},
    this.invasive = false,
  });
}

const List<_Treatment> _homeTreatments = [
  _Treatment(
    title: 'Masker tanah liat (clay)',
    icon: Icons.layers_outlined,
    purpose: 'Membantu menyerap minyak berlebih dan membersihkan pori.',
    frequency: '1–2 kali seminggu, maksimal 10 menit',
    steps: [
      'Bersihkan wajah dan keringkan dengan handuk bersih.',
      'Oles tipis di area berminyak seperti dahi, hidung, dan dagu.',
      'Diamkan, bilas sebelum masker benar-benar kering dan mengeras.',
      'Lanjutkan dengan pelembab.',
    ],
    caution: 'Kurang cocok untuk kulit kering atau sensitif.',
    matches: {'Berminyak', 'Pori besar', 'Berjerawat'},
  ),
  _Treatment(
    title: 'Masker hidrasi',
    icon: Icons.water_drop_outlined,
    purpose: 'Menambah kelembapan dan membantu kulit terasa lebih tenang.',
    frequency: '2–3 kali seminggu, sekitar 15 menit',
    steps: [
      'Bersihkan wajah, lalu pakai toner atau essence bila ada.',
      'Pasang sheet mask atau oles masker gel secara merata.',
      'Diamkan sesuai petunjuk kemasan, lalu tepuk sisa essence hingga meresap.',
      'Tutup dengan pelembab.',
    ],
    caution: 'Pilih produk tanpa pewangi kuat bila kulit sensitif.',
    matches: {'Kering', 'Sensitif', 'Kusam', 'Normal', 'Dehidrasi', 'Iritasi'},
  ),
  _Treatment(
    title: 'Eksfoliasi lembut',
    icon: Icons.auto_awesome_outlined,
    purpose: 'Membantu mengangkat sel kulit mati agar tekstur tampak lebih halus.',
    frequency: '1–2 kali seminggu',
    steps: [
      'Pilih eksfoliator lembut (AHA/BHA konsentrasi rendah atau enzim).',
      'Pakai pada wajah bersih dan kering, hindari area mata dan bibir.',
      'Bilas sesuai petunjuk, lalu pakai pelembab.',
      'Pagi harinya wajib memakai tabir surya.',
    ],
    caution: 'Hentikan bila terasa perih atau kemerahan. Jangan digabung dengan retinol di malam yang sama.',
    matches: {'Kusam', 'Pori besar', 'Berjerawat', 'Flek hitam', 'Bekas jerawat', 'Berminyak'},
  ),
  _Treatment(
    title: 'Hidrasi ekstra',
    icon: Icons.opacity_outlined,
    purpose: 'Menjaga skin barrier agar kulit tidak mudah kering dan iritasi.',
    frequency: 'Setiap hari, terutama malam hari',
    steps: [
      'Pakai essence atau serum pelembap (misalnya hyaluronic acid) di kulit yang masih lembap.',
      'Lanjutkan dengan pelembab yang cukup kaya.',
      'Hindari air terlalu panas saat mencuci wajah.',
    ],
    caution: 'Bila kulit perih atau gatal terus-menerus, kurangi produk dan konsultasikan ke dokter kulit.',
    matches: {'Kering', 'Sensitif', 'Dehidrasi', 'Iritasi'},
  ),
  _Treatment(
    title: 'Perawatan jerawat (spot)',
    icon: Icons.circle_outlined,
    purpose: 'Membantu merawat jerawat ringan tanpa membuatnya iritasi.',
    frequency: 'Saat ada jerawat, 1 kali sehari',
    steps: [
      'Bersihkan wajah dengan lembut.',
      'Tempel patch hidrokoloid atau oles spot treatment (misalnya salicylic acid) tipis di jerawatnya saja.',
      'Jangan memencet atau menggaruk jerawat.',
    ],
    caution: 'Jerawat meradang, nyeri, atau muncul terus sebaiknya diperiksa dokter kulit.',
    matches: {'Berjerawat'},
  ),
];

const List<_Treatment> _proTreatments = [
  _Treatment(
    title: 'Facial oleh terapis kulit',
    icon: Icons.face_retouching_natural,
    purpose: 'Pembersihan mendalam, ekstraksi komedo, dan masker oleh tenaga terlatih.',
    frequency: 'Sekitar 4–6 minggu sekali',
    steps: [
      'Pilih klinik atau salon yang terpercaya dan higienis.',
      'Sampaikan jenis kulit, masalah kulit, dan produk yang sedang dipakai.',
      'Ikuti saran perawatan setelahnya, termasuk tabir surya.',
    ],
    caution: 'Tunda bila kulit sedang iritasi atau jerawat sedang meradang parah.',
    matches: {'Berminyak', 'Pori besar', 'Berjerawat', 'Kusam'},
  ),
  _Treatment(
    title: 'Chemical peel',
    icon: Icons.science_outlined,
    purpose: 'Larutan asam untuk membantu memperbaiki tekstur dan menyamarkan noda.',
    frequency: 'Berupa seri sesuai saran dokter, biasanya beberapa minggu sekali',
    steps: [
      'Konsultasi dan pemeriksaan kulit oleh dokter.',
      'Peel dilakukan oleh tenaga ahli sesuai kekuatan yang cocok.',
      'Setelahnya kulit bisa kemerahan atau mengelupas, jadi wajib tabir surya.',
    ],
    caution: 'Kulit bisa jadi lebih sensitif sesudahnya. Perlu pertimbangan khusus pada kulit sensitif.',
    matches: {'Kusam', 'Flek hitam', 'Bekas jerawat', 'Penuaan', 'Pori besar'},
    invasive: true,
  ),
  _Treatment(
    title: 'Microneedling',
    icon: Icons.touch_app_outlined,
    purpose: 'Membantu memperbaiki tampilan bekas jerawat dan tekstur kulit.',
    frequency: 'Satu seri, jarak antar sesi sekitar 4–6 minggu',
    steps: [
      'Konsultasi dengan dokter untuk menilai kondisi kulit.',
      'Tindakan dilakukan dengan alat steril oleh tenaga medis.',
      'Ikuti perawatan pasca tindakan untuk mengurangi risiko iritasi.',
    ],
    caution: 'Tidak dilakukan saat jerawat aktif meradang atau ada luka di area wajah.',
    matches: {'Pori besar', 'Bekas jerawat', 'Penuaan'},
    invasive: true,
  ),
  _Treatment(
    title: 'Laser',
    icon: Icons.flare_outlined,
    purpose: 'Membantu menyamarkan bekas jerawat dan noda tertentu.',
    frequency: 'Ditentukan dokter sesuai jenis laser dan kondisi kulit',
    steps: [
      'Konsultasi dokter kulit untuk memilih jenis laser yang sesuai.',
      'Siapkan kulit sesuai arahan dokter sebelum tindakan.',
      'Hindari paparan matahari berlebih dan pakai tabir surya setelahnya.',
    ],
    caution: 'Ada masa pemulihan dan risiko efek samping. Hanya dilakukan oleh tenaga ahli.',
    matches: {'Flek hitam', 'Bekas jerawat', 'Penuaan'},
    invasive: true,
  ),
  _Treatment(
    title: 'Konsultasi dokter kulit',
    icon: Icons.medical_services_outlined,
    purpose: 'Langkah terbaik bila masalah kulit tidak membaik dengan perawatan rumahan.',
    frequency: 'Kapan saja dibutuhkan',
    steps: [
      'Datang bila jerawat meradang parah, nyeri, atau meninggalkan bekas dalam.',
      'Datang juga bila kulit sering iritasi atau ada perubahan yang mengkhawatirkan.',
      'Bawa daftar produk yang sedang kamu pakai.',
    ],
    caution: 'Hasil scan di aplikasi hanya indikasi, bukan diagnosis medis.',
    matches: {'Iritasi'},
  ),
];

class CareGuideScreen extends StatefulWidget {
  CareGuideScreen({super.key});

  @override
  State<CareGuideScreen> createState() => _CareGuideScreenState();
}

class _CareGuideScreenState extends State<CareGuideScreen> {
  int _tab = 0; // 0 = Rutinitas, 1 = Treatment
  String _time = 'Pagi';
  int _treatmentType = 0; // 0 = Rumahan, 1 = Profesional

  @override
  Widget build(BuildContext context) {
    final latest = AppSession.instance.latestScan;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeader(
                title: 'Panduan perawatan',
                subtitle: 'Rutinitas harian dan treatment sesuai kondisimu.',
              ),
              SizedBox(height: 18),
              _buildForYouBanner(latest),
              SizedBox(height: 18),
              _buildSegment(
                labels: ['Rutinitas', 'Treatment'],
                selected: _tab,
                onChanged: (i) => setState(() => _tab = i),
              ),
              SizedBox(height: 18),
              if (_tab == 0) ..._buildRoutine(latest) else ..._buildTreatment(latest),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForYouBanner(ScanRecord? latest) {
    final age = AppSession.instance.ageValue ?? latest?.age;
    final parts = <String>[
      if (latest != null) latest.skinType,
      if (latest != null) ...latest.problems,
      if (age != null) '$age th',
    ];
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: kHeroGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.auto_awesome, color: AppColors.coral),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Disesuaikan untukmu',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
                SizedBox(height: 2),
                Text(
                  parts.isEmpty
                      ? 'Lakukan scan dulu agar saran lebih sesuai.'
                      : parts.join(' · '),
                  style: TextStyle(fontSize: 12.5, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegment({
    required List<String> labels,
    required int selected,
    required ValueChanged<int> onChanged,
  }) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Color(0xFFF1E9E4),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: List.generate(labels.length, (i) {
          final isSel = i == selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(i),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  color: isSel ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: isSel ? AppShadows.soft : null,
                ),
                child: Center(
                  child: Text(
                    labels[i],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: isSel ? AppColors.coral : AppColors.inkSoft,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // ---------------- Rutinitas ----------------

  List<Widget> _buildRoutine(ScanRecord? latest) {
    final isMorning = _time == 'Pagi';
    String serumText = 'Pakai sesuai bahan aktif yang cocok.';
    if (latest != null) {
      final names = ingredientsFor(latest.skinType, latest.problems)
          .take(2)
          .map((e) => e.name)
          .join(' atau ');
      serumText = 'Sesuai hasil scan: $names.';
    }

    final steps = <List<String>>[
      ['Pembersih wajah', 'Bersihkan wajah dengan lembut.'],
      ['Serum', serumText],
      ['Pelembab', 'Ratakan tipis ke seluruh wajah.'],
      if (isMorning)
        ['Tabir surya', 'Wajib di pagi hari sebagai langkah terakhir.'],
    ];

    return [
      Row(
        children: [
          Pill('Pagi',
              icon: Icons.wb_sunny_outlined,
              selected: isMorning,
              background: isMorning ? AppColors.coral : Colors.white,
              foreground: isMorning ? Colors.white : AppColors.inkSoft,
              onTap: () => setState(() => _time = 'Pagi')),
          SizedBox(width: 10),
          Pill('Malam',
              icon: Icons.nightlight_outlined,
              selected: !isMorning,
              background: !isMorning ? AppColors.coral : Colors.white,
              foreground: !isMorning ? Colors.white : AppColors.inkSoft,
              onTap: () => setState(() => _time = 'Malam')),
        ],
      ),
      SizedBox(height: 16),
      for (int i = 0; i < steps.length; i++) ...[
        SoftCard(
          radius: 20,
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: kBrandGradient,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text('${i + 1}',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 15)),
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(steps[i][0],
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                    SizedBox(height: 2),
                    Text(steps[i][1],
                        style: TextStyle(
                            fontSize: 12.5, color: AppColors.inkSoft, height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
      ],
      SizedBox(height: 4),
      Text(
        'Tabir surya hanya dipakai di pagi hari. Bahan aktif serum menyesuaikan jenis kulit dan masalah kulit hasil scan.',
        style: TextStyle(fontSize: 11.5, color: Colors.black45, height: 1.45),
      ),
    ];
  }

  // ---------------- Treatment ----------------

  List<Widget> _buildTreatment(ScanRecord? latest) {
    final isHome = _treatmentType == 0;
    final source = isHome ? _homeTreatments : _proTreatments;
    final age = AppSession.instance.ageValue ?? latest?.age;

    final profile = <String>{
      if (latest != null) latest.skinType,
      if (latest != null) ...latest.problems,
    };

    bool isMatch(_Treatment t) => t.matches.any(profile.contains);

    // Yang cocok dengan hasil scan ditampilkan lebih dulu.
    final sorted = [...source];
    sorted.sort((a, b) {
      final am = isMatch(a) ? 0 : 1;
      final bm = isMatch(b) ? 0 : 1;
      return am.compareTo(bm);
    });

    return [
      _buildSegment(
        labels: ['Rumahan', 'Profesional'],
        selected: _treatmentType,
        onChanged: (i) => setState(() => _treatmentType = i),
      ),
      SizedBox(height: 16),
      if (isHome)
        _buildNotice(
          icon: Icons.health_and_safety_outlined,
          title: 'Patch test dulu',
          text:
              'Sebelum memakai bahan baru, oles sedikit di belakang telinga atau lipatan siku, tunggu 24 jam. Jika muncul kemerahan, gatal, atau perih, jangan dipakai.',
          bg: AppColors.sageSoft,
          fg: AppColors.sage,
        )
      else
        _buildNotice(
          icon: Icons.medical_services_outlined,
          title: 'Konsultasikan dulu',
          text:
              'Treatment profesional dilakukan oleh tenaga ahli. Konsultasikan ke dokter kulit sebelum memulai.',
          bg: AppColors.amberSoft,
          fg: AppColors.amber,
        ),
      if (!isHome && age != null && age < 18) ...[
        SizedBox(height: 12),
        _buildNotice(
          icon: Icons.cake_outlined,
          title: 'Usia di bawah 18 tahun',
          text:
              'Peel, microneedling, dan laser sebaiknya hanya dilakukan atas saran dokter kulit.',
          bg: AppColors.blush,
          fg: AppColors.coralDark,
        ),
      ],
      SizedBox(height: 16),
      for (final t in sorted) ...[
        _TreatmentCard(treatment: t, recommended: isMatch(t)),
        SizedBox(height: 12),
      ],
      SizedBox(height: 4),
      Text(
        'Saran disesuaikan dengan jenis kulit, masalah kulit, dan usia. Bersifat edukasi, bukan diagnosis medis.',
        style: TextStyle(fontSize: 11.5, color: Colors.black45, height: 1.45),
      ),
    ];
  }

  Widget _buildNotice({
    required IconData icon,
    required String title,
    required String text,
    required Color bg,
    required Color fg,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: fg, size: 22),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 13.5, fontWeight: FontWeight.w800, color: fg)),
                SizedBox(height: 4),
                Text(text,
                    style: TextStyle(fontSize: 12.5, color: fg, height: 1.45)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TreatmentCard extends StatelessWidget {
  final _Treatment treatment;
  final bool recommended;
  const _TreatmentCard({required this.treatment, required this.recommended});

  @override
  Widget build(BuildContext context) {
    final t = treatment;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppShadows.soft,
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          collapsedShape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.blush,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(t.icon, color: AppColors.coral, size: 22),
          ),
          title: Text(t.title,
              style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
          subtitle: Padding(
            padding: EdgeInsets.only(top: 4),
            child: recommended
                ? Align(
                    alignment: Alignment.centerLeft,
                    child: Pill('Cocok untuk hasil scanmu',
                        background: AppColors.sageSoft,
                        foreground: AppColors.sage,
                        icon: Icons.check_circle_outline),
                  )
                : Text(t.frequency,
                    style: TextStyle(fontSize: 12, color: AppColors.inkSoft)),
          ),
          children: [
            Text(t.purpose,
                style: TextStyle(fontSize: 13, height: 1.45)),
            SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.schedule_rounded, size: 16, color: AppColors.coral),
                SizedBox(width: 8),
                Expanded(
                  child: Text(t.frequency,
                      style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.coralDark)),
                ),
              ],
            ),
            SizedBox(height: 14),
            SectionLabel('Langkah'),
            SizedBox(height: 8),
            for (int i = 0; i < t.steps.length; i++)
              Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: AppColors.blush,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text('${i + 1}',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: AppColors.coral)),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(t.steps[i],
                          style: TextStyle(
                              fontSize: 12.5, color: AppColors.inkSoft, height: 1.45)),
                    ),
                  ],
                ),
              ),
            SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.amberSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded,
                      size: 18, color: AppColors.amber),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(t.caution,
                        style: TextStyle(
                            fontSize: 12, color: AppColors.amber, height: 1.4)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
