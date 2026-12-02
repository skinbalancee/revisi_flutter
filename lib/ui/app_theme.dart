import 'package:flutter/material.dart';
import 'app_session.dart';
import 'home_screen.dart';
import 'scan_guide.dart';
import 'history_screen.dart';
import 'compare_screen.dart';
import 'scan_image.dart';
import 'profile_screen.dart';

class AppColors {
  static const Color coral = Color(0xFFD97059);
  static const Color coralDark = Color(0xFFBF5640);
  static const Color peach = Color(0xFFFFD3C6);
  static const Color blush = Color(0xFFFFF0EC);
  static const Color bg = Color(0xFFFBF8F5);
  static const Color ink = Color(0xFF2B2320);
  static const Color inkSoft = Color(0xFF7D6F69);
  static const Color line = Color(0xFFF0E6E0);
  static const Color sage = Color(0xFF5E9378);
  static const Color sageSoft = Color(0xFFE5F2EA);
  static const Color amber = Color(0xFFB7791F);
  static const Color amberSoft = Color(0xFFFFF4DC);
}

class AppShadows {
  static const List<BoxShadow> soft = [
    BoxShadow(color: Color(0x14B0603F), blurRadius: 20, offset: Offset(0, 8)),
  ];
  static const List<BoxShadow> lift = [
    BoxShadow(color: Color(0x33D97059), blurRadius: 24, offset: Offset(0, 10)),
  ];
}

const LinearGradient kBrandGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFE88A72), Color(0xFFD25F48)],
);

const LinearGradient kHeroGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFFFE1D6), Color(0xFFFFC2AF)],
);

/// Tombol kembali bulat dengan bayangan lembut.
class AppBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  const AppBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pop(context),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: AppShadows.soft,
        ),
        child: Icon(Icons.arrow_back_ios_new_rounded,
            color: AppColors.ink, size: 18),
      ),
    );
  }
}

/// Header halaman: tombol kembali + judul + subjudul.
class AppHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showBack;
  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBack) ...[AppBackButton(), SizedBox(width: 14)],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              if (subtitle != null) ...[
                SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: TextStyle(fontSize: 12, color: AppColors.inkSoft),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class SoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final Gradient? gradient;
  final VoidCallback? onTap;
  final double radius;

  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.color = Colors.white,
    this.gradient,
    this.onTap,
    this.radius = 22,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: gradient == null ? color : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.line),
        boxShadow: AppShadows.soft,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
    // Muncul pelan dari bawah saat pertama tampil.
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
      builder: (context, v, w) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, (1 - v) * 16), child: w),
      ),
      child: card,
    );
  }
}

class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.8,
        color: AppColors.inkSoft,
      ),
    );
  }
}

class Pill extends StatelessWidget {
  final String label;
  final bool selected;
  final Color? background;
  final Color? foreground;
  final IconData? icon;
  final VoidCallback? onTap;

  const Pill(
    this.label, {
    super.key,
    this.selected = false,
    this.background,
    this.foreground,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = background ?? (selected ? AppColors.coral : AppColors.blush);
    final fg = foreground ?? (selected ? Colors.white : AppColors.coral);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: fg),
              SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: enabled ? kBrandGradient : null,
        color: enabled ? null : Color(0xFFE6DAD5),
        borderRadius: BorderRadius.circular(18),
        boxShadow: enabled ? AppShadows.lift : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onPressed,
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: Colors.white, size: 20),
                  SizedBox(width: 8),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.coral, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        onPressed: onPressed,
        icon: icon == null
            ? SizedBox.shrink()
            : Icon(icon, color: AppColors.coral, size: 20),
        label: Text(
          label,
          style: TextStyle(
            color: AppColors.coral,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

/// Tombol "Masuk dengan Google" dengan logo Google 4 warna.
class GoogleSignInButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool loading;
  final String label;

  const GoogleSignInButton({
    super.key,
    required this.onPressed,
    this.loading = false,
    this.label = 'Masuk dengan Google',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: BorderSide(color: AppColors.line, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        onPressed: loading ? null : onPressed,
        child: loading
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.coral,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GoogleLogo(size: 20),
                  SizedBox(width: 10),
                  Text(
                    label,
                    style: TextStyle(
                      color: AppColors.ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class GoogleLogo extends StatelessWidget {
  final double size;
  const GoogleLogo({super.key, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _GoogleLogoPainter(),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.2;
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    paint.color = Color(0xFFEA4335); // Merah
    canvas.drawArc(rect, -2.45, 1.85, false, paint);
    paint.color = Color(0xFFFBBC05); // Kuning
    canvas.drawArc(rect, 2.45, 1.38, false, paint);
    paint.color = Color(0xFF34A853); // Hijau
    canvas.drawArc(rect, 0.72, 1.73, false, paint);
    paint.color = Color(0xFF4285F4); // Biru
    canvas.drawArc(rect, -0.05, 0.82, false, paint);

    final barPaint = Paint()
      ..color = Color(0xFF4285F4)
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.square;
    canvas.drawLine(
      Offset(size.width * 0.52, size.height * 0.5),
      Offset(size.width * 0.88, size.height * 0.5),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FieldLabel extends StatelessWidget {
  final String text;
  const FieldLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
      ),
    );
  }
}

/// Foto scan (jika ada) atau placeholder wajah.
class ScanThumb extends StatelessWidget {
  final String? imagePath;
  final double size;
  final double radius;
  const ScanThumb({super.key, this.imagePath, this.size = 56, this.radius = 16});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(radius),
      ),
      clipBehavior: Clip.antiAlias,
      child: imagePath == null
          ? Icon(Icons.face_retouching_natural,
              color: AppColors.coral, size: size * 0.5)
          : _buildImage(),
    );
  }

  Widget _buildImage() {
    return scanImageWidget(imagePath!, size);
  }
}

/// Bottom navigation bersama untuk semua tab utama.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  const AppBottomNav({super.key, required this.currentIndex});

  void _go(BuildContext context, int index) {
    if (index == currentIndex) return;
    final s = AppSession.instance;

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ScanGuideScreen(userName: s.userName)),
      );
      return;
    }

    if (index == 0) {
      Navigator.pushAndRemoveUntil(
        context,
        _fade(HomeScreen(
          userName: s.userName,
          userEmail: s.userEmail,
          age: s.age,
          gender: s.gender,
        )),
        (route) => false,
      );
      return;
    }

    final Widget page;
    if (index == 2) {
      page = HistoryScreen();
    } else if (index == 3) {
      page = CompareScreen();
    } else {
      page = ProfileScreen(
        userName: s.userName,
        userEmail: s.userEmail,
        age: s.age,
        gender: s.gender,
      );
    }
    Navigator.pushReplacement(context, _fade(page));
  }

  Route _fade(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) =>
          FadeTransition(opacity: animation, child: child),
      transitionDuration: Duration(milliseconds: 180),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = <List<dynamic>>[
      [Icons.home_outlined, Icons.home_rounded, 'Beranda'],
      [Icons.camera_alt_outlined, Icons.camera_alt_rounded, 'Scan'],
      [Icons.history_rounded, Icons.history_rounded, 'Riwayat'],
      [Icons.compare_outlined, Icons.compare_rounded, 'Bandingkan'],
      [Icons.person_outline_rounded, Icons.person_rounded, 'Profil'],
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 24,
            offset: Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(8, 10, 8, 8),
          child: Row(
            children: List.generate(items.length, (i) {
              final selected = i == currentIndex;
              final isScan = i == 1;
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _go(context, i),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: isScan ? kBrandGradient : null,
                          color: isScan
                              ? null
                              : (selected ? AppColors.blush : Colors.transparent),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: isScan ? AppShadows.lift : null,
                        ),
                        child: Icon(
                          (selected ? items[i][1] : items[i][0]) as IconData,
                          size: 24,
                          color: isScan
                              ? Colors.white
                              : (selected ? AppColors.coral : Color(0xFFA89B95)),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        items[i][2] as String,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: (selected || isScan)
                              ? FontWeight.w800
                              : FontWeight.w500,
                          color: (selected || isScan)
                              ? AppColors.coral
                              : Color(0xFFA89B95),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}