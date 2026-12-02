import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_session.dart';
import 'app_theme.dart';
import 'login.dart';

class ProfileScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String age;
  final String gender;

  ProfileScreen({
    super.key,
    this.userName = "Pengguna",
    this.userEmail = "email@domain.com",
    this.age = "-",
    this.gender = "-",
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black54.withValues(alpha: 0.6),
      builder: (BuildContext dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Keluar dari akun?',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                SizedBox(height: 10),
                Text(
                  'Kamu perlu masuk lagi untuk melihat riwayat dan pengingat.',
                  style: TextStyle(
                      fontSize: 13, color: AppColors.inkSoft, height: 1.4),
                ),
                SizedBox(height: 24),
                SecondaryButton(
                  label: 'Batal',
                  onPressed: () => Navigator.pop(dialogContext),
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFC0392B),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18)),
                    ),
                    onPressed: () {
                      final s = AppSession.instance;
                      s.userName = 'Pengguna';
                      s.userEmail = 'email@domain.com';
                      s.age = '-';
                      s.gender = '-';

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                        (route) => false,
                      );
                    },
                    child: Text('Ya, keluar',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showEditSheet() {
    final s = AppSession.instance;
    final nameController = TextEditingController(text: s.userName);
    final ageController = TextEditingController(text: s.age == '-' ? '' : s.age);
    String gender = s.gender == '-' ? 'Perempuan' : s.gender;
    String? ageError;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheet) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Edit profil',
                        style:
                            TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    SizedBox(height: 18),
                    FieldLabel('Nama'),
                    TextField(controller: nameController),
                    SizedBox(height: 16),
                    FieldLabel('Usia'),
                    TextField(
                      controller: ageController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(2),
                      ],
                      decoration: InputDecoration(
                        hintText: 'cth. 21',
                        errorText: ageError,
                      ),
                    ),
                    SizedBox(height: 16),
                    FieldLabel('Jenis kelamin'),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        for (final g in [
                          'Perempuan',
                          'Laki-laki',
                          'Lainnya',
                          'Tidak ingin menyebut',
                        ])
                          Pill(
                            g,
                            background: gender == g
                                ? AppColors.coral
                                : Color(0xFFF6EFEB),
                            foreground:
                                gender == g ? Colors.white : AppColors.ink,
                            onTap: () => setSheet(() => gender = g),
                          ),
                      ],
                    ),
                    SizedBox(height: 24),
                    PrimaryButton(
                      label: 'Simpan',
                      onPressed: () {
                        final raw = ageController.text.trim();
                        if (raw.isNotEmpty) {
                          final v = int.tryParse(raw);
                          if (v == null || v < 10 || v > 90) {
                            setSheet(() =>
                                ageError = 'Masukkan usia antara 10 dan 90 tahun');
                            return;
                          }
                        }
                        AppSession.instance.setProfile(
                          name: nameController.text,
                          age: raw,
                          gender: gender,
                        );
                        Navigator.pop(sheetContext);
                        if (mounted) setState(() {});
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppSession.instance;
    final name = s.userName;
    final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : 'U';
    final displayAge = s.age != '-' && s.age.isNotEmpty ? '${s.age} tahun' : '-';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Akun',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
              SizedBox(height: 20),
              SoftCard(
                radius: 26,
                padding: EdgeInsets.all(22),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 62,
                          height: 62,
                          decoration: BoxDecoration(
                            gradient: kBrandGradient,
                            shape: BoxShape.circle,
                            boxShadow: AppShadows.lift,
                          ),
                          child: Center(
                            child: Text(initial,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800)),
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(name,
                                  style: TextStyle(
                                      fontSize: 18, fontWeight: FontWeight.w800)),
                              SizedBox(height: 2),
                              Text(s.userEmail,
                                  style: TextStyle(
                                      fontSize: 13, color: AppColors.inkSoft)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Divider(height: 1, color: AppColors.line),
                    SizedBox(height: 16),
                    _infoRow(Icons.cake_outlined, 'Usia', displayAge),
                    SizedBox(height: 14),
                    _infoRow(Icons.person_outline_rounded, 'Jenis kelamin', s.gender),
                    SizedBox(height: 14),
                    _infoRow(Icons.history_rounded, 'Scan tersimpan',
                        '${s.scans.length}'),
                  ],
                ),
              ),
              SizedBox(height: 16),
              SecondaryButton(
                label: 'Edit profil',
                icon: Icons.edit_outlined,
                onPressed: _showEditSheet,
              ),
              SizedBox(height: 36),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Color(0xFFD9534F), width: 1.5),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                  ),
                  onPressed: () => _showLogoutDialog(context),
                  icon: Icon(Icons.logout_rounded,
                      color: Color(0xFFD9534F), size: 20),
                  label: Text('Keluar',
                      style: TextStyle(
                          color: Color(0xFFD9534F),
                          fontSize: 15,
                          fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(currentIndex: 4),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.blush,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 18, color: AppColors.coral),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Text(label,
              style: TextStyle(fontSize: 13, color: AppColors.inkSoft)),
        ),
        Text(value,
            style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
      ],
    );
  }
}