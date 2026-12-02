import 'package:flutter/material.dart';
import 'app_session.dart';
import 'lifestyle_tips.dart';
import 'app_theme.dart';
import 'lifestyle_widgets.dart';

/// Pola tidur: pencatatan kebiasaan + tips sesuai jenis dan masalah kulit.
class SleepPatternScreen extends StatefulWidget {
  SleepPatternScreen({super.key});

  @override
  State<SleepPatternScreen> createState() => _SleepPatternScreenState();
}

class _SleepPatternScreenState extends State<SleepPatternScreen> {
  TimeOfDay _bedTime = TimeOfDay(hour: 23, minute: 0);
  TimeOfDay _wakeTime = TimeOfDay(hour: 6, minute: 0);
  String _quality = 'Cukup';

  static const _qualities = ['Kurang', 'Cukup', 'Baik'];

  Color _qualityColor(String q) {
    if (q == 'Baik') return AppColors.sage;
    if (q == 'Cukup') return AppColors.amber;
    return AppColors.coral;
  }

  IconData _qualityIcon(String q) {
    if (q == 'Baik') return Icons.sentiment_very_satisfied_rounded;
    if (q == 'Cukup') return Icons.sentiment_neutral_rounded;
    return Icons.sentiment_dissatisfied_rounded;
  }

  double get _hours {
    int diff = (_wakeTime.hour * 60 + _wakeTime.minute) -
        (_bedTime.hour * 60 + _bedTime.minute);
    if (diff <= 0) diff += 24 * 60;
    return diff / 60.0;
  }

  String _durationText(double h) {
    final total = (h * 60).round();
    final j = total ~/ 60;
    final m = total % 60;
    return m == 0 ? '$j jam' : '$j jam $m menit';
  }

  String _hint(double h) {
    if (h < 6) return 'Masih di bawah anjuran 7–9 jam per malam.';
    if (h < 7) return 'Sedikit di bawah anjuran 7–9 jam per malam.';
    if (h <= 9) return 'Sudah sesuai anjuran 7–9 jam per malam.';
    return 'Lebih dari 9 jam. Jaga jam tidur tetap teratur.';
  }

  Future<void> _pickTime(bool isBed) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isBed ? _bedTime : _wakeTime,
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (isBed) {
        _bedTime = picked;
      } else {
        _wakeTime = picked;
      }
    });
  }

  void _save() {
    AppSession.instance.saveSleepLog(
      SleepLog(date: DateTime.now(), hours: _hours, quality: _quality),
    );
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Catatan tidur hari ini tersimpan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeader(
                title: 'Pola tidur',
                subtitle: 'Catat tidurmu dan pantau kebiasaannya.',
              ),
              SizedBox(height: 20),
              _buildHero(),
              SizedBox(height: 16),
              _buildInputCard(),
              SizedBox(height: 16),
              PrimaryButton(
                label: 'Simpan catatan',
                icon: Icons.check_rounded,
                onPressed: _save,
              ),
              SizedBox(height: 24),
              _buildSummary(),
              SizedBox(height: 24),
              LifestyleTipsSection(kind: TipKind.tidur),
              if (AppSession.instance.latestScan == null) ...[
                SizedBox(height: 4),
                ScanCta(),
                SizedBox(height: 12),
              ],
              SizedBox(height: 8),
              LifestyleDisclaimer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3B2A45), Color(0xFF8A4F5E)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppShadows.soft,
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
                color: Colors.white.withValues(alpha: 0.07),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 28,
            top: 24,
            child: Icon(Icons.nightlight_round, size: 46, color: Color(0xFFFFD3C6)),
          ),
          Positioned(
            right: 88,
            top: 40,
            child: Icon(Icons.star_rounded,
                size: 12, color: Colors.white.withValues(alpha: 0.7)),
          ),
          Positioned(
            right: 70,
            top: 90,
            child: Icon(Icons.star_rounded,
                size: 9, color: Colors.white.withValues(alpha: 0.5)),
          ),
          Positioned(
            right: 20,
            top: 96,
            child: Icon(Icons.star_rounded,
                size: 14, color: Colors.white.withValues(alpha: 0.6)),
          ),
          Padding(
            padding: EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Durasi tidur',
                    style: TextStyle(
                        fontSize: 13, color: Colors.white.withValues(alpha: 0.8))),
                SizedBox(height: 4),
                Text(_durationText(_hours),
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                SizedBox(height: 6),
                SizedBox(
                  width: 230,
                  child: Text(_hint(_hours),
                      style: TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          color: Colors.white.withValues(alpha: 0.85))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputCard() {
    return SoftCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel('Catatan tidur hari ini'),
          SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _timeBox(Icons.bedtime_outlined, 'Waktu tidur', _bedTime,
                    () => _pickTime(true)),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _timeBox(Icons.wb_twilight_rounded, 'Waktu bangun', _wakeTime,
                    () => _pickTime(false)),
              ),
            ],
          ),
          SizedBox(height: 20),
          FieldLabel('Kualitas tidur'),
          Row(
            children: [
              for (final q in _qualities) ...[
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _quality = q),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 160),
                      padding: EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _quality == q
                            ? _qualityColor(q).withValues(alpha: 0.14)
                            : Color(0xFFF6EFEB),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: _quality == q ? _qualityColor(q) : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(_qualityIcon(q),
                              size: 24,
                              color: _quality == q
                                  ? _qualityColor(q)
                                  : AppColors.inkSoft),
                          SizedBox(height: 4),
                          Text(q,
                              style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                  color: _quality == q
                                      ? _qualityColor(q)
                                      : AppColors.inkSoft)),
                        ],
                      ),
                    ),
                  ),
                ),
                if (q != _qualities.last) SizedBox(width: 10),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _timeBox(IconData icon, String label, TimeOfDay time, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Color(0xFFF8F2EE),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: AppColors.coral),
                SizedBox(width: 6),
                Text(label,
                    style: TextStyle(fontSize: 12, color: AppColors.inkSoft)),
              ],
            ),
            SizedBox(height: 8),
            Text(time.format(context),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }

  Widget _buildSummary() {
    final logs = AppSession.instance.sleepLogs;
    final recent = logs.length > 7 ? logs.sublist(logs.length - 7) : logs;
    final avg = recent.isEmpty
        ? null
        : recent.map((e) => e.hours).reduce((a, b) => a + b) / recent.length;

    return SoftCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: SectionLabel('Ringkasan 7 catatan terakhir')),
              Icon(Icons.bar_chart_rounded, color: AppColors.coral, size: 20),
            ],
          ),
          SizedBox(height: 18),
          if (recent.isEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 22),
              decoration: BoxDecoration(
                color: Color(0xFFF8F2EE),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Icon(Icons.insights_rounded, color: AppColors.coral, size: 30),
                  SizedBox(height: 8),
                  Text('Belum ada catatan',
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
                  SizedBox(height: 2),
                  Text('Simpan catatan pertamamu di atas',
                      style: TextStyle(fontSize: 12, color: AppColors.inkSoft)),
                ],
              ),
            )
          else
            SizedBox(
              height: 130,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final l in recent)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(l.hours.toStringAsFixed(1),
                            style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.inkSoft)),
                        SizedBox(height: 4),
                        Container(
                          width: 26,
                          height: (l.hours / 12 * 80).clamp(8.0, 90.0).toDouble(),
                          decoration: BoxDecoration(
                            color: _qualityColor(l.quality),
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text('${l.date.day}/${l.date.month}',
                            style: TextStyle(fontSize: 10.5, color: AppColors.inkSoft)),
                      ],
                    ),
                ],
              ),
            ),
          SizedBox(height: 14),
          Row(
            children: [
              for (final q in _qualities) ...[
                Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: _qualityColor(q),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 5),
                Text(q, style: TextStyle(fontSize: 11.5, color: AppColors.inkSoft)),
                SizedBox(width: 14),
              ],
            ],
          ),
          SizedBox(height: 14),
          Divider(height: 1, color: AppColors.line),
          SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Rata-rata durasi',
                  style: TextStyle(fontSize: 13, color: AppColors.inkSoft)),
              Text(avg == null ? '-' : _durationText(avg),
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
            ],
          ),
        ],
      ),
    );
  }
}
