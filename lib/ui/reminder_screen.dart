import 'package:flutter/material.dart';
import 'app_session.dart';
import 'app_theme.dart';

class ReminderScreen extends StatefulWidget {
  ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  static const _dayLabels = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

  static const Map<String, IconData> _icons = {
    'pagi': Icons.wb_sunny_rounded,
    'malam': Icons.nightlight_round,
    'rutin': Icons.spa_rounded,
    'scan': Icons.face_retouching_natural,
  };

  static const Map<String, Color> _tints = {
    'pagi': Color(0xFFE9A23B),
    'malam': Color(0xFF7A5C9E),
    'rutin': Color(0xFF5E9378),
    'scan': Color(0xFFD97059),
  };

  String _time(ReminderItem r) =>
      '${r.hour.toString().padLeft(2, '0')}:${r.minute.toString().padLeft(2, '0')}';

  Future<void> _pickTime(ReminderItem r) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: r.hour, minute: r.minute),
    );
    if (picked == null || !mounted) return;
    setState(() {
      r.hour = picked.hour;
      r.minute = picked.minute;
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = AppSession.instance.reminders;
    final active = items.where((e) => e.enabled).length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeader(
                title: 'Pengingat',
                subtitle: 'Atur jadwal harian dan mingguan.',
              ),
              SizedBox(height: 20),
              _buildHero(active, items.length),
              SizedBox(height: 18),
              for (final r in items) ...[
                _buildCard(r),
                SizedBox(height: 14),
              ],
              SizedBox(height: 6),
              PrimaryButton(
                label: 'Simpan pengaturan',
                icon: Icons.check_rounded,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Pengaturan pengingat tersimpan')),
                  );
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: 14),
              Text(
                'Notifikasi di perangkat akan aktif setelah fitur notifikasi terpasang. Saat ini jadwalmu tersimpan di aplikasi.',
                style: TextStyle(fontSize: 11.5, color: Colors.black45, height: 1.45),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHero(int active, int total) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: kBrandGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppShadows.lift,
      ),
      child: Stack(
        children: [
          Positioned(
            right: -24,
            top: -24,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 26,
            top: 22,
            child: Icon(Icons.notifications_active_rounded,
                size: 44, color: Colors.white.withValues(alpha: 0.9)),
          ),
          Padding(
            padding: EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pengingat aktif',
                    style: TextStyle(
                        fontSize: 13, color: Colors.white.withValues(alpha: 0.85))),
                SizedBox(height: 4),
                Text('$active dari $total',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                SizedBox(height: 6),
                Text('Rutin itu kunci, kulit butuh konsistensi.',
                    style: TextStyle(
                        fontSize: 12.5, color: Colors.white.withValues(alpha: 0.9))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(ReminderItem r) {
    final tint = _tints[r.id] ?? AppColors.coral;
    return SoftCard(
      radius: 24,
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: tint.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(_icons[r.id] ?? Icons.alarm, color: tint),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.title,
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                    SizedBox(height: 2),
                    Text(r.subtitle,
                        style: TextStyle(fontSize: 12, color: AppColors.inkSoft)),
                  ],
                ),
              ),
              Switch(
                value: r.enabled,
                activeThumbColor: Colors.white,
                activeTrackColor: AppColors.coral,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Color(0xFFDCD0CA),
                onChanged: (v) => setState(() => r.enabled = v),
              ),
            ],
          ),
          SizedBox(height: 14),
          Row(
            children: [
              GestureDetector(
                onTap: () => _pickTime(r),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  decoration: BoxDecoration(
                    color: r.enabled ? AppColors.blush : Color(0xFFF3EDE9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.access_time_rounded,
                          size: 16,
                          color: r.enabled ? AppColors.coral : AppColors.inkSoft),
                      SizedBox(width: 6),
                      Text(_time(r),
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: r.enabled ? AppColors.coralDark : AppColors.inkSoft)),
                      SizedBox(width: 6),
                      Icon(Icons.edit_outlined, size: 13, color: AppColors.inkSoft),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 12),
              if (!r.weekly)
                Text('Setiap hari',
                    style: TextStyle(fontSize: 12.5, color: AppColors.inkSoft)),
            ],
          ),
          if (r.weekly) ...[
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (int d = 1; d <= 7; d++)
                  GestureDetector(
                    onTap: () => setState(() {
                      if (r.days.contains(d)) {
                        if (r.days.length > 1) r.days.remove(d);
                      } else {
                        r.days.add(d);
                      }
                    }),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 150),
                      width: 38,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: r.days.contains(d)
                            ? (r.enabled ? AppColors.coral : Color(0xFFBDB0AA))
                            : Color(0xFFF3EDE9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(_dayLabels[d - 1],
                          style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: r.days.contains(d)
                                  ? Colors.white
                                  : AppColors.inkSoft)),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
