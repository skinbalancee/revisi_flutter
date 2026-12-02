import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_session.dart';
import 'app_theme.dart';
import 'home_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  final String userName;
  final String email;

  ProfileSetupScreen({
    super.key,
    this.userName = "Pengguna",
    this.email = "email@domain.com",
  });

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  String selectedGender = "Perempuan";
  late TextEditingController _nameController;
  final TextEditingController _ageController = TextEditingController();
  String? _ageError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.userName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _save() {
    final raw = _ageController.text.trim();
    if (raw.isNotEmpty) {
      final value = int.tryParse(raw);
      if (value == null || value < 10 || value > 90) {
        setState(() => _ageError = 'Masukkan usia antara 10 dan 90 tahun');
        return;
      }
    }
    AppSession.instance.setProfile(
      name: _nameController.text,
      email: widget.email,
      age: raw.isEmpty ? '-' : raw,
      gender: selectedGender,
    );
    final s = AppSession.instance;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(
          userName: s.userName,
          userEmail: s.userEmail,
          age: s.age,
          gender: s.gender,
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Pill('Langkah 2 dari 2'),
              SizedBox(height: 14),
              Text(
                'Lengkapi profilmu',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 8),
              Text(
                'Data ini disimpan di profil SkinBalance. Usia dipakai untuk menyesuaikan rekomendasi bahan aktif dan saran treatment.',
                style: TextStyle(fontSize: 13, color: AppColors.inkSoft, height: 1.45),
              ),
              SizedBox(height: 24),
              SoftCard(
                padding: EdgeInsets.all(22),
                radius: 28,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldLabel('Nama'),
                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(hintText: 'Nama lengkap'),
                    ),
                    SizedBox(height: 18),
                    FieldLabel('Usia'),
                    TextField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(2),
                      ],
                      onChanged: (_) {
                        if (_ageError != null) setState(() => _ageError = null);
                      },
                      decoration: InputDecoration(
                        hintText: 'cth. 21',
                        errorText: _ageError,
                        helperText:
                            'Boleh diisi sekarang. Kamu juga akan ditanya usia setiap kali scan.',
                        helperMaxLines: 2,
                      ),
                    ),
                    SizedBox(height: 22),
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
                            selected: selectedGender == g,
                            background: selectedGender == g
                                ? AppColors.coral
                                : Color(0xFFF6EFEB),
                            foreground: selectedGender == g
                                ? Colors.white
                                : AppColors.ink,
                            onTap: () => setState(() => selectedGender = g),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              PrimaryButton(label: 'Simpan', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
