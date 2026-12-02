import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'login.dart';

/// Layar pembuka beranimasi sebelum Login:
/// logo muncul membesar, cincin berdenyut, nama dan tagline muncul bergantian,
/// bar loading berjalan, lalu otomatis pindah ke Login. Ketuk layar untuk melewati.
class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Animasi masuk (sekali jalan)
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 1700),
  );
  // Animasi berulang (cincin berdenyut dan lingkaran melayang)
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: Duration(seconds: 4),
  )..repeat();
  // Bar loading, sekaligus penentu kapan pindah ke Login
  late final AnimationController _load = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 3200),
  );

  late final Animation<double> _logoScale = CurvedAnimation(
    parent: _intro,
    curve: Interval(0.0, 0.55, curve: Curves.easeOutBack),
  );
  late final Animation<double> _logoFade = CurvedAnimation(
    parent: _intro,
    curve: Interval(0.0, 0.3, curve: Curves.easeOut),
  );
  late final Animation<double> _titleFade = CurvedAnimation(
    parent: _intro,
    curve: Interval(0.45, 0.8, curve: Curves.easeOut),
  );
  late final Animation<double> _tagFade = CurvedAnimation(
    parent: _intro,
    curve: Interval(0.65, 1.0, curve: Curves.easeOut),
  );

  bool _gone = false;

  @override
  void initState() {
    super.initState();
    _intro.forward();
    _load.forward();
    _load.addStatusListener((status) {
      if (status == AnimationStatus.completed) _goNext();
    });
  }

  void _goNext() {
    if (_gone || !mounted) return;
    _gone = true;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: Duration(milliseconds: 700),
        pageBuilder: (_, __, ___) => LoginScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _intro.dispose();
    _loop.dispose();
    _load.dispose();
    super.dispose();
  }

  Widget _floatingCircle(double t, double phase, double size, double alpha,
      {double? left, double? right, double? top, double? bottom}) {
    final dy = math.sin((t + phase) * 2 * math.pi) * 16;
    return Positioned(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
      child: Transform.translate(
        offset: Offset(0, dy),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: alpha),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  Widget _ring(double t) {
    return Opacity(
      opacity: ((1 - t) * 0.4).clamp(0.0, 1.0),
      child: Transform.scale(
        scale: 1 + t * 1.1,
        child: Container(
          width: 112,
          height: 112,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goNext,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(gradient: kBrandGradient),
          child: AnimatedBuilder(
            animation: Listenable.merge([_intro, _loop, _load]),
            builder: (context, _) {
              final t = _loop.value;
              return Stack(
                children: [
                  _floatingCircle(t, 0.0, 220, 0.10, left: -70, top: 60),
                  _floatingCircle(t, 0.35, 150, 0.08, right: -40, top: 190),
                  _floatingCircle(t, 0.7, 260, 0.07, left: -90, bottom: -60),
                  _floatingCircle(t, 0.15, 90, 0.10, right: 40, bottom: 120),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 112,
                          height: 112,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              _ring(t),
                              _ring((t + 0.5) % 1),
                              Opacity(
                                opacity: _logoFade.value.clamp(0.0, 1.0),
                                child: Transform.scale(
                                  scale: _logoScale.value,
                                  child: Container(
                                    width: 96,
                                    height: 96,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(32),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0x33000000),
                                          blurRadius: 24,
                                          offset: Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Icon(Icons.spa_rounded,
                                        color: AppColors.coral, size: 50),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30),
                        Opacity(
                          opacity: _titleFade.value.clamp(0.0, 1.0),
                          child: Transform.translate(
                            offset: Offset(0, 16 * (1 - _titleFade.value)),
                            child: Text(
                              'SkinBalance',
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Opacity(
                          opacity: _tagFade.value.clamp(0.0, 1.0),
                          child: Transform.translate(
                            offset: Offset(0, 12 * (1 - _tagFade.value)),
                            child: Text(
                              'Kenali kulitmu, rawat dengan tepat',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.4,
                                color: Colors.white.withValues(alpha: 0.92),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 56,
                    child: Opacity(
                      opacity: _tagFade.value.clamp(0.0, 1.0),
                      child: Column(
                        children: [
                          Container(
                            width: 130,
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Container(
                              width: 130 * _load.value,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
