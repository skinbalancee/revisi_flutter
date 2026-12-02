import 'package:flutter/material.dart';
import 'app_session.dart';
import 'lifestyle_tips.dart';
import 'app_theme.dart';
import 'age_input_sheet.dart';

/// Kartu "Tips untuk kulitmu": mengambil jenis dan masalah kulit dari scan terakhir.
class LifestyleTipsSection extends StatelessWidget {
  final TipKind kind;
  const LifestyleTipsSection({super.key, required this.kind});

  @override
  Widget build(BuildContext context) {
    final latest = AppSession.instance.latestScan;
    final tips = lifestyleTips(kind, latest?.skinType, latest?.problems ?? []);
    final judul = kind == TipKind.tidur ? 'Tips tidur untuk kulitmu' : 'Tips makan untuk kulitmu';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(judul, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        SizedBox(height: 10),
        _profileBanner(context, latest),
        SizedBox(height: 14),
        for (final t in tips) ...[
          _TipTile(tip: t),
          SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _profileBanner(BuildContext context, ScanRecord? latest) {
    if (latest == null) {
      return SoftCard(
        radius: 20,
        padding: EdgeInsets.all(16),
        color: AppColors.blush,
        child: Row(
          children: [
            Icon(Icons.face_retouching_natural, color: AppColors.coral),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Belum ada hasil scan. Tips di bawah masih umum. Scan wajah dulu agar sesuai jenis dan masalah kulitmu.',
                style: TextStyle(fontSize: 12.5, color: AppColors.coralDark, height: 1.4),
              ),
            ),
          ],
        ),
      );
    }
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Pill(latest.skinType,
            icon: Icons.water_drop_outlined,
            background: AppColors.coral,
            foreground: Colors.white),
        for (final p in latest.problems) Pill(p),
        Text('dari scan ${formatTanggal(latest.date)}',
            style: TextStyle(fontSize: 11.5, color: AppColors.inkSoft)),
      ],
    );
  }
}

class _TipTile extends StatelessWidget {
  final LifestyleTip tip;
  const _TipTile({required this.tip});

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      radius: 22,
      padding: EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: kHeroGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(tip.icon, color: AppColors.coralDark, size: 22),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tip.title,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Text(tip.text,
                    style: TextStyle(
                        fontSize: 12.5, color: AppColors.inkSoft, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LifestyleDisclaimer extends StatelessWidget {
  const LifestyleDisclaimer({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Tips bersifat edukasi dan kaitan umum, bukan diagnosis atau pengganti saran dokter kulit. Respons tiap orang bisa berbeda.',
      style: TextStyle(fontSize: 11.5, color: Colors.black45, height: 1.45),
    );
  }
}

/// Tombol ajakan scan, dipakai bila belum ada hasil scan.
class ScanCta extends StatelessWidget {
  const ScanCta({super.key});

  @override
  Widget build(BuildContext context) {
    return SecondaryButton(
      label: 'Scan wajah sekarang',
      icon: Icons.camera_alt_rounded,
      onPressed: () => startScanWithAge(context),
    );
  }
}
