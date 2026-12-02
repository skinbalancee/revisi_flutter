import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'ui/app_theme.dart';
import 'ui/splash_screen.dart';

void main() {
  runApp(SkinBalanceApp());
}

class SkinBalanceApp extends StatelessWidget {
  SkinBalanceApp({super.key});

  OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final baseText = GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.light().textTheme,
    ).apply(bodyColor: AppColors.ink, displayColor: AppColors.ink);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SkinBalance',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.coral,
          primary: AppColors.coral,
          surface: Colors.white,
        ),
        textTheme: baseText,
        scaffoldBackgroundColor: AppColors.bg,
        splashFactory: InkRipple.splashFactory,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          hintStyle: TextStyle(color: Colors.black38, fontSize: 14),
          enabledBorder: _border(AppColors.line),
          border: _border(AppColors.line),
          focusedBorder: _border(AppColors.coral, 1.5),
          errorBorder: _border(Color(0xFFD9534F), 1.5),
          focusedErrorBorder: _border(Color(0xFFD9534F), 1.5),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.coral,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
        bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.ink,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      home: SplashScreen(),
    );
  }
}
