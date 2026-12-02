import 'package:flutter/material.dart';
import 'app_session.dart';
import 'app_theme.dart';
import 'age_input_sheet.dart';

/// Fitur terpisah dari Riwayat: pilih dua scan, lalu lihat perubahannya.
class CompareScreen extends StatefulWidget {
  CompareScreen({super.key});

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  String? _beforeId;
  String? _afterId;

  @override
  void initState() {
    super.initState();
    final scans = AppSession.instance.scans; // terbaru dulu
    if (scans.length >= 2) {
      _afterId = scans.first.id;
      _beforeId = scans.last.id;
    }
  }

  ScanRecord? _find(String? id) {
    if (id == null) return null;
    for (final s in AppSession.instance.scans) {
      if (s.id == id) return s;
    }
    return null;
  }

  Future<void> _pick(bool isBefore) async {
    final scans = AppSession.instance.scans;
    final otherId = isBefore ? _afterId : _beforeId;
    final chosen = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 16, 24, 20),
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
              SizedBox(height: 16),
              Text(isBefore ? 'Pilih scan Before' : 'Pilih scan After',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              SizedBox(height: 12),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final s in scans)
                      if (s.id != otherId)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: ScanThumb(
                              imagePath: s.imagePath, size: 44, radius: 14),
                          title: Text(formatTanggal(s.date),
                              style: TextStyle(fontWeight: FontWeight.w800)),
                          subtitle: Text(s.summary),
                          onTap: () => Navigator.pop(context, s.id),
                        ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (chosen == null || !mounted) return;
    setState(() {
      if (isBefore) {
        _beforeId = chosen;
      } else {
        _afterId = chosen;
      }
      // Pastikan Before selalu lebih lama dari After.
      final b = _find(_beforeId);
      final a = _find(_afterId);
      if (b != null && a != null && b.date.isAfter(a.date)) {
        final tmp = _beforeId;
        _beforeId = _afterId;
        _afterId = tmp;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scans = AppSession.instance.scans;
    final before = _find(_beforeId);
    final after = _find(_afterId);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeader(
                title: 'Before–After',
                subtitle: 'Bandingkan dua scan untuk melihat perubahan kulitmu.',
                showBack: Navigator.canPop(context),
              ),
              SizedBox(height: 20),
              if (scans.length < 2)
                _buildNotEnough(scans.length)
              else ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildSlot('BEFORE', before, true)),
                    SizedBox(width: 12),
                    Expanded(child: _buildSlot('AFTER', after, false)),
                  ],
                ),
                SizedBox(height: 18),
                if (before != null && after != null) _buildResult(before, after),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(currentIndex: 3),
    );
  }

  Widget _buildSlot(String label, ScanRecord? r, bool isBefore) {
    return SoftCard(
      padding: EdgeInsets.all(14),
      radius: 22,
      onTap: () => _pick(isBefore),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Pill(label,
                  selected: !isBefore,
                  background: isBefore ? Color(0xFFF1E9E4) : AppColors.coral,
                  foreground: isBefore ? AppColors.inkSoft : Colors.white),
              Spacer(),
              Icon(Icons.swap_horiz_rounded, size: 18, color: AppColors.inkSoft),
            ],
          ),
          SizedBox(height: 12),
          Center(
            child: ScanThumb(imagePath: r?.imagePath, size: 110, radius: 20),
          ),
          SizedBox(height: 12),
          Text(r == null ? 'Pilih scan' : formatTanggal(r.date),
              style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
          if (r != null) ...[
            SizedBox(height: 6),
            Text(r.skinType,
                style: TextStyle(fontSize: 12, color: AppColors.inkSoft)),
            SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final p in r.problems) Pill(p),
                if (r.problems.isEmpty)
                  Pill('Tidak ada masalah',
                      background: AppColors.sageSoft, foreground: AppColors.sage),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResult(ScanRecord before, ScanRecord after) {
    final resolved = before.problems.where((p) => !after.problems.contains(p)).toList();
    final persisting = after.problems.where((p) => before.problems.contains(p)).toList();
    final added = after.problems.where((p) => !before.problems.contains(p)).toList();
    final days = after.date.difference(before.date).inDays;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SoftCard(
          gradient: kHeroGradient,
          child: Row(
            children: [
              Icon(Icons.event_note_rounded, color: AppColors.coral),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  days <= 0
                      ? 'Kedua scan dilakukan pada hari yang sama.'
                      : 'Selang waktu $days hari antara kedua scan.',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        SoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionLabel('Perubahan kondisi kulit'),
              SizedBox(height: 14),
              _changeRow(
                icon: Icons.water_drop_outlined,
                title: 'Jenis kulit',
                chips: [
                  before.skinType == after.skinType
                      ? '${after.skinType} (tetap)'
                      : '${before.skinType} → ${after.skinType}',
                ],
                bg: Color(0xFFF6EFEB),
                fg: AppColors.inkSoft,
              ),
              Divider(height: 26, color: AppColors.line),
              _changeRow(
                icon: Icons.check_circle_outline,
                title: 'Tidak terdeteksi lagi',
                chips: resolved,
                bg: AppColors.sageSoft,
                fg: AppColors.sage,
              ),
              Divider(height: 26, color: AppColors.line),
              _changeRow(
                icon: Icons.remove_circle_outline,
                title: 'Masih terdeteksi',
                chips: persisting,
                bg: AppColors.amberSoft,
                fg: AppColors.amber,
              ),
              Divider(height: 26, color: AppColors.line),
              _changeRow(
                icon: Icons.add_circle_outline,
                title: 'Baru terdeteksi',
                chips: added,
                bg: AppColors.blush,
                fg: AppColors.coral,
              ),
            ],
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Perbandingan bersifat indikasi dan edukasi, bukan diagnosis medis. Pakai pencahayaan yang sama agar hasil lebih sebanding.',
          style: TextStyle(fontSize: 11.5, color: Colors.black45, height: 1.45),
        ),
      ],
    );
  }

  Widget _changeRow({
    required IconData icon,
    required String title,
    required List<String> chips,
    required Color bg,
    required Color fg,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: fg, size: 22),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              if (chips.isEmpty)
                Text('Tidak ada',
                    style: TextStyle(fontSize: 12.5, color: AppColors.inkSoft))
              else
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final c in chips)
                      Pill(c, background: bg, foreground: fg),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNotEnough(int count) {
    return SoftCard(
      padding: EdgeInsets.all(28),
      child: Column(
        children: [
          Icon(Icons.compare_rounded, size: 46, color: AppColors.coral),
          SizedBox(height: 14),
          Text('Butuh minimal 2 scan',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          SizedBox(height: 6),
          Text(
            count == 0
                ? 'Lakukan scan dulu, lalu scan lagi nanti untuk melihat perubahan.'
                : 'Kamu baru punya 1 scan. Scan lagi untuk membandingkan.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: AppColors.inkSoft, height: 1.45),
          ),
          SizedBox(height: 18),
          PrimaryButton(
            label: 'Mulai scan',
            icon: Icons.camera_alt_rounded,
            onPressed: () => startScanWithAge(context),
          ),
        ],
      ),
    );
  }
}
