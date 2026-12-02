import 'package:flutter/material.dart';
import 'app_session.dart';
import 'app_theme.dart';
import 'age_input_sheet.dart';
import 'scan_guide.dart';
import 'product_recommendation_screen.dart';
import 'chatbot_screen.dart';
import 'care_guide_screen.dart';
import 'active_ingredients_screen.dart';
import 'history_screen.dart';
import 'compare_screen.dart';
import 'sleep_pattern_screen.dart';
import 'diet_pattern_screen.dart';
import 'reminder_screen.dart';
import 'skin_analysis_screen.dart';

/// Warna aksen untuk ikon menu supaya beranda lebih hidup.
class _Accent {
  final Color color;
  final Gradient gradient;
  const _Accent(this.color, this.gradient);
}

const _Accent _coral = _Accent(Color(0xFFD25F48), kBrandGradient);
const _Accent _sage = _Accent(
  Color(0xFF4F8A6B),
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF86BC9B), Color(0xFF4F8A6B)],
  ),
);
const _Accent _amber = _Accent(
  Color(0xFFD9923A),
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF3BC6A), Color(0xFFD9923A)],
  ),
);
const _Accent _plum = _Accent(
  Color(0xFF7F62AE),
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFB093D6), Color(0xFF7F62AE)],
  ),
);
const _Accent _sky = _Accent(
  Color(0xFF4F86B8),
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF86B8E0), Color(0xFF4F86B8)],
  ),
);

const List<String> _dailyTips = [
  'Pakai tabir surya setiap pagi, bahkan saat mendung atau di dalam ruangan.',
  'Cuci wajah maksimal 2x sehari. Terlalu sering justru bisa membuat kulit iritasi.',
  'Cukupi air putih agar kulit tetap terhidrasi dari dalam.',
  'Ganti sarung bantal secara rutin untuk mengurangi kotoran yang menempel di wajah.',
  'Coba produk baru satu per satu dan lakukan patch test lebih dulu.',
  'Tidur cukup membantu kulit memperbaiki diri di malam hari.',
  'Jangan memencet jerawat. Ini bisa memperparah peradangan dan meninggalkan bekas.',
];

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String age;
  final String gender;

  HomeScreen({
    super.key,
    this.userName = "Pengguna",
    this.userEmail = "email@domain.com",
    this.age = "-",
    this.gender = "-",
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _open(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page))
        .then((_) {
      if (mounted) setState(() {});
    });
  }

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 11) return 'Selamat pagi';
    if (h < 15) return 'Selamat siang';
    if (h < 18) return 'Selamat sore';
    return 'Selamat malam';
  }

  @override
  Widget build(BuildContext context) {
    final session = AppSession.instance;
    final latest = session.latestScan;
    final initial = widget.userName.trim().isNotEmpty
        ? widget.userName.trim()[0].toUpperCase()
        : 'U';
    final activeReminders = session.reminders.where((r) => r.enabled).length;
    final tip = _dailyTips[(DateTime.now().weekday - 1) % _dailyTips.length];

    return Scaffold(
      body: Stack(
        children: [
          // Hiasan latar yang lembut di belakang konten
          Positioned(
            top: -70,
            right: -50,
            child: Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                color: AppColors.peach.withValues(alpha: 0.55),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 330,
            left: -90,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.sage.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(initial),
                  SizedBox(height: 22),
                  _buildHero(),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _stat(
                          Icons.document_scanner_outlined,
                          _coral,
                          '${session.scans.length}',
                          'Total scan',
                          () => _open(HistoryScreen()),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _stat(
                          Icons.notifications_active_outlined,
                          _amber,
                          '$activeReminders',
                          'Pengingat aktif',
                          () => _open(ReminderScreen()),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _stat(
                          Icons.water_drop_outlined,
                          _sky,
                          '${session.waterGlasses}',
                          'Gelas air',
                          () => _open(DietPatternScreen()),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  latest != null ? _buildLatestScan(latest) : _buildNoScan(),
                  SizedBox(height: 16),
                  _buildTip(tip),
                  SizedBox(height: 26),
                  _sectionTitle('Pantau kulitmu', 'Catatan dan perkembangan'),
                  SizedBox(height: 12),
                  _grid([
                    _tile(Icons.history_rounded, 'Riwayat scan',
                        'Semua hasil scan', _coral,
                        () => _open(HistoryScreen())),
                    _tile(Icons.compare_rounded, 'Before–After',
                        'Bandingkan dua scan', _plum,
                        () => _open(CompareScreen())),
                    _tile(Icons.nightlight_outlined, 'Pola tidur',
                        'Catat dan arahan', _sky,
                        () => _open(SleepPatternScreen())),
                    _tile(Icons.restaurant_menu_rounded, 'Pola makan',
                        'Catat dan arahan', _amber,
                        () => _open(DietPatternScreen())),
                  ]),
                  SizedBox(height: 24),
                  _sectionTitle('Perawatan', 'Rutinitas dan produk'),
                  SizedBox(height: 12),
                  _grid([
                    _tile(Icons.spa_outlined, 'Panduan perawatan',
                        'Rutinitas harian', _sage,
                        () => _open(CareGuideScreen())),
                    _tile(Icons.science_outlined, 'Bahan aktif',
                        'Kenali kandungan', _plum,
                        () => _open(ActiveIngredientsScreen())),
                    _tile(Icons.shopping_bag_outlined, 'Produk',
                        'Rekomendasi skincare', _coral,
                        () => _open(ProductRecommendationScreen())),
                    _tile(Icons.notifications_none_rounded, 'Pengingat',
                        'Jadwal perawatan', _amber,
                        () => _open(ReminderScreen())),
                  ]),
                  SizedBox(height: 24),
                  _buildChatBanner(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(currentIndex: 0),
    );
  }

  Widget _buildHeader(String initial) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_greeting(),
                  style: TextStyle(fontSize: 13, color: AppColors.inkSoft)),
              SizedBox(height: 2),
              Text(
                'Halo, ${widget.userName}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => _open(ReminderScreen()),
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: AppShadows.soft,
            ),
            child: Icon(Icons.notifications_none_rounded,
                color: AppColors.ink, size: 22),
          ),
        ),
        SizedBox(width: 10),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            gradient: kBrandGradient,
            shape: BoxShape.circle,
            boxShadow: AppShadows.lift,
          ),
          child: Center(
            child: Text(
              initial,
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: kBrandGradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: AppShadows.lift,
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 60,
            bottom: -50,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Ilustrasi wajah dengan kilau
          Positioned(
            right: 20,
            top: 22,
            child: Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Container(
                  width: 66,
                  height: 66,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.face_retouching_natural,
                      color: AppColors.coral, size: 36),
                ),
              ),
            ),
          ),
          Positioned(
            right: 14,
            top: 14,
            child: Icon(Icons.auto_awesome,
                size: 18, color: Colors.white.withValues(alpha: 0.9)),
          ),
          Positioned(
            right: 112,
            top: 92,
            child: Icon(Icons.auto_awesome,
                size: 12, color: Colors.white.withValues(alpha: 0.7)),
          ),
          Padding(
            padding: EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Pill('Analisis AI',
                    icon: Icons.bolt_rounded,
                    background: Colors.white.withValues(alpha: 0.22),
                    foreground: Colors.white),
                SizedBox(height: 14),
                Text('Scan wajah\nhari ini',
                    style: TextStyle(
                      fontSize: 25,
                      height: 1.15,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    )),
                SizedBox(height: 8),
                SizedBox(
                  width: 230,
                  child: Text(
                    'Ketahui jenis dan masalah kulitmu dalam beberapa detik.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.coralDark,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () => startScanWithAge(context),
                        icon: Icon(Icons.camera_alt_rounded, size: 18),
                        label: Text('Mulai scan',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w800)),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.14),
                          side: BorderSide(
                              color: Colors.white.withValues(alpha: 0.8),
                              width: 1.4),
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () => _open(
                            ScanGuideScreen(userName: widget.userName)),
                        child: Text('Panduan scan',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(IconData icon, _Accent a, String value, String label,
      VoidCallback onTap) {
    return SoftCard(
      onTap: onTap,
      radius: 20,
      padding: EdgeInsets.fromLTRB(12, 12, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: a.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 18, color: a.color),
          ),
          SizedBox(height: 10),
          Text(value,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: AppColors.inkSoft)),
        ],
      ),
    );
  }

  Widget _buildLatestScan(ScanRecord r) {
    return SoftCard(
      onTap: () => _open(SkinAnalysisScreen(record: r)),
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          ScanThumb(imagePath: r.imagePath, size: 64, radius: 20),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionLabel('Scan terakhir · ${formatTanggal(r.date)}'),
                SizedBox(height: 6),
                Text(
                  'Kulit ${r.skinType}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final p in r.problems.take(3))
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.blush,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(p,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.coralDark,
                            )),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: AppColors.inkSoft),
        ],
      ),
    );
  }

  Widget _buildNoScan() {
    return SoftCard(
      onTap: () => startScanWithAge(context),
      gradient: kHeroGradient,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.add_a_photo_outlined, color: AppColors.coral),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              'Belum ada scan. Mulai scan pertamamu untuk melihat hasilnya di sini.',
              style: TextStyle(
                  fontSize: 13, height: 1.45, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTip(String tip) {
    return SoftCard(
      radius: 22,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.sageSoft, Color(0xFFF4FAF6)],
      ),
      padding: EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: _amber.gradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Icons.lightbulb_outline_rounded,
                color: Colors.white, size: 22),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionLabel('Tips hari ini'),
                SizedBox(height: 6),
                Text(tip,
                    style: TextStyle(
                        fontSize: 13, height: 1.45, color: AppColors.ink)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        SizedBox(width: 10),
        Padding(
          padding: EdgeInsets.only(bottom: 2),
          child: Text(subtitle,
              style: TextStyle(fontSize: 12, color: AppColors.inkSoft)),
        ),
      ],
    );
  }

  Widget _grid(List<Widget> children) {
    // Layar sempit (HP): 2 kolom. Layar lebar (Chrome/tablet): 4 kolom.
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 680 ? 4 : 2;
        return GridView(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 82,
          ),
          children: children,
        );
      },
    );
  }

  Widget _tile(IconData icon, String title, String subtitle, _Accent a,
      VoidCallback onTap) {
    return SoftCard(
      onTap: onTap,
      radius: 20,
      padding: EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: a.gradient,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: a.color.withValues(alpha: 0.28),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w800, height: 1.2),
                ),
                SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11, color: AppColors.inkSoft),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatBanner() {
    return SoftCard(
      onTap: () => _open(ChatbotScreen()),
      gradient: _plum.gradient,
      radius: 26,
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tanya soal skincare',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                SizedBox(height: 6),
                Text(
                  'Chatbot siap menjawab seputar rutinitas dan bahan aktif.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.45,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 14),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.chat_bubble_outline_rounded,
                color: Colors.white, size: 22),
          ),
        ],
      ),
    );
  }
}