import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_session.dart';
import 'app_theme.dart';
import 'face_scan_screen.dart';

/// Dipanggil setiap kali pengguna akan scan: minta usia dulu, lalu buka kamera.
Future<void> startScanWithAge(BuildContext context) async {
  final age = await showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    builder: (_) => AgeInputSheet(initialAge: AppSession.instance.ageValue),
  );
  if (age == null || !context.mounted) return;
  AppSession.instance.setProfile(age: age.toString());
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => FaceScanScreen(age: age)),
  );
}

class AgeInputSheet extends StatefulWidget {
  final int? initialAge;
  const AgeInputSheet({super.key, this.initialAge});

  @override
  State<AgeInputSheet> createState() => _AgeInputSheetState();
}

class _AgeInputSheetState extends State<AgeInputSheet> {
  late final TextEditingController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.initialAge?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _step(int delta) {
    final current = int.tryParse(_controller.text) ?? 20;
    final int next = (current + delta).clamp(10, 90).toInt();
    setState(() {
      _controller.text = next.toString();
      _controller.selection = TextSelection.collapsed(offset: _controller.text.length);
      _error = null;
    });
  }

  void _submit() {
    final value = int.tryParse(_controller.text.trim());
    if (value == null) {
      setState(() => _error = 'Usia harus diisi sebelum scan');
      return;
    }
    if (value < 10 || value > 90) {
      setState(() => _error = 'Masukkan usia antara 10 dan 90 tahun');
      return;
    }
    Navigator.pop(context, value);
  }

  Widget _roundButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.blush,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.coral),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(24, 12, 24, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.line,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.blush,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.cake_outlined, color: AppColors.coral, size: 26),
            ),
            SizedBox(height: 16),
            Text(
              'Berapa usiamu sekarang?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 6),
            Text(
              'Usia diisi sebelum setiap scan supaya bahan aktif dan saran treatment sesuai kondisimu saat ini.',
              style: TextStyle(fontSize: 13, color: AppColors.inkSoft, height: 1.45),
            ),
            SizedBox(height: 22),
            Row(
              children: [
                _roundButton(Icons.remove, () => _step(-1)),
                SizedBox(width: 14),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(2),
                    ],
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                    onChanged: (_) {
                      if (_error != null) setState(() => _error = null);
                    },
                    decoration: InputDecoration(
                      hintText: '21',
                      suffixText: 'tahun',
                      errorText: _error,
                    ),
                  ),
                ),
                SizedBox(width: 14),
                _roundButton(Icons.add, () => _step(1)),
              ],
            ),
            SizedBox(height: 24),
            PrimaryButton(
              label: 'Lanjut ke scan',
              icon: Icons.camera_alt_rounded,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
