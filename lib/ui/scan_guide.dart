import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'age_input_sheet.dart';
import 'home_screen.dart';

class ScanGuideScreen extends StatelessWidget {
  final String userName;
  ScanGuideScreen({super.key, this.userName = "Pengguna"});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppBackButton(),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomeScreen(userName: userName),
                        ),
                        (route) => false,
                      );
                    },
                    child: Text(
                      'Ke Beranda',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.coral,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 22),
              Text('Cara scan wajah',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
              SizedBox(height: 6),
              Text(
                'Ikuti 4 langkah ini agar hasil analisis lebih akurat.',
                style: TextStyle(fontSize: 13, color: AppColors.inkSoft),
              ),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 170,
                decoration: BoxDecoration(
                  gradient: kHeroGradient,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Center(
                  child: Container(
                    width: 100,
                    height: 128,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.all(Radius.elliptical(100, 128)),
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                    ),
                    child: Icon(Icons.face_retouching_natural,
                        size: 60, color: AppColors.coral),
                  ),
                ),
              ),
              SizedBox(height: 24),
              _buildStepItem('1', Icons.wb_sunny_outlined, 'Cari cahaya yang cukup',
                  'Hadap jendela atau lampu terang. Hindari bayangan di wajah.'),
              SizedBox(height: 14),
              _buildStepItem('2', Icons.sentiment_satisfied_alt_outlined,
                  'Wajah bersih dan terlihat',
                  'Lepas kacamata, masker, dan topi. Rapikan rambut dari dahi, sebaiknya tanpa makeup.'),
              SizedBox(height: 14),
              _buildStepItem('3', Icons.center_focus_strong_outlined,
                  'Posisikan wajah di bingkai',
                  'Kamera sejajar mata, jarak sekitar 30 cm, wajah menghadap lurus.'),
              SizedBox(height: 14),
              _buildStepItem('4', Icons.timer_outlined, 'Ekspresi netral',
                  'Tahan sebentar sampai foto terambil dan jangan bergerak.'),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.blush,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(Icons.cake_outlined, color: AppColors.coral, size: 20),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Sebelum scan, kamu akan diminta mengisi usia agar saran lebih sesuai.',
                        style: TextStyle(
                            fontSize: 12.5, color: AppColors.coralDark, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 28),
              PrimaryButton(
                label: 'Mulai scan',
                icon: Icons.camera_alt_rounded,
                onPressed: () => startScanWithAge(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepItem(
      String number, IconData icon, String title, String description) {
    return SoftCard(
      padding: EdgeInsets.all(14),
      radius: 20,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.blush,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.coral, size: 21),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$number. $title',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                SizedBox(height: 3),
                Text(description,
                    style: TextStyle(
                        fontSize: 12.5, color: AppColors.inkSoft, height: 1.45)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
