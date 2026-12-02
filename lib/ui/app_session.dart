/// Data sesi sederhana (tanpa backend): profil pengguna + riwayat scan.
/// Nanti bisa diganti dengan data dari backend NestJS.

const List<String> _bulan = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

String formatTanggal(DateTime d) => '${d.day} ${_bulan[d.month - 1]} ${d.year}';

class ScanRecord {
  final String id;
  final DateTime date;
  final String skinType;
  final List<String> problems;
  final int? age;
  final String? imagePath;

  const ScanRecord({
    required this.id,
    required this.date,
    required this.skinType,
    required this.problems,
    this.age,
    this.imagePath,
  });

  String get summary => [skinType, ...problems].join(', ');
}

class SleepLog {
  final DateTime date;
  final double hours;
  final String quality; // Kurang / Cukup / Baik

  const SleepLog({required this.date, required this.hours, required this.quality});
}

class DietLog {
  final DateTime date;
  final String mealTime; // Sarapan / Makan siang / Makan malam / Camilan
  final String note;

  const DietLog({required this.date, required this.mealTime, required this.note});
}

class ReminderItem {
  final String id;
  final String title;
  final String subtitle;
  final bool weekly;
  int hour;
  int minute;
  Set<int> days; // 1 = Senin ... 7 = Minggu (dipakai untuk pengingat mingguan)
  bool enabled;

  ReminderItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.weekly,
    required this.hour,
    required this.minute,
    required this.days,
    required this.enabled,
  });
}

class AppSession {
  AppSession._() {
    _seed();
  }
  static final AppSession instance = AppSession._();

  String userName = 'Pengguna';
  String userEmail = 'email@domain.com';
  String age = '-';
  String gender = '-';

  // Urut dari yang terbaru ke yang terlama.
  final List<ScanRecord> _scans = [];

  final List<ReminderItem> reminders = [
    ReminderItem(
      id: 'pagi',
      title: 'Skincare pagi',
      subtitle: 'Pembersih, serum, pelembab, tabir surya',
      weekly: false,
      hour: 7,
      minute: 0,
      days: {1, 2, 3, 4, 5, 6, 7},
      enabled: true,
    ),
    ReminderItem(
      id: 'malam',
      title: 'Skincare malam',
      subtitle: 'Pembersih, serum, pelembab',
      weekly: false,
      hour: 20,
      minute: 0,
      days: {1, 2, 3, 4, 5, 6, 7},
      enabled: true,
    ),
    ReminderItem(
      id: 'rutin',
      title: 'Rutinitas perawatan',
      subtitle: 'Masker atau eksfoliasi lembut',
      weekly: true,
      hour: 19,
      minute: 0,
      days: {3, 6},
      enabled: false,
    ),
    ReminderItem(
      id: 'scan',
      title: 'Scan ulang mingguan',
      subtitle: 'Pantau perubahan kulitmu',
      weekly: true,
      hour: 9,
      minute: 0,
      days: {7},
      enabled: true,
    ),
  ];

  // Catatan pola tidur (terlama ke terbaru).
  final List<SleepLog> sleepLogs = [];

  void saveSleepLog(SleepLog log) {
    sleepLogs.removeWhere((l) =>
        l.date.year == log.date.year &&
        l.date.month == log.date.month &&
        l.date.day == log.date.day);
    sleepLogs.add(log);
  }

  // Catatan makan (terlama ke terbaru).
  final List<DietLog> dietLogs = [];

  void addDietLog(DietLog log) => dietLogs.add(log);
  void removeDietLog(DietLog log) => dietLogs.remove(log);

  // Gelas air putih hari ini (1 gelas ≈ 250 ml). Otomatis kembali 0 saat ganti hari.
  int _waterGlasses = 0;
  DateTime _waterDate = DateTime.now();

  int get waterGlasses {
    final now = DateTime.now();
    if (_waterDate.year != now.year ||
        _waterDate.month != now.month ||
        _waterDate.day != now.day) {
      _waterGlasses = 0;
      _waterDate = now;
    }
    return _waterGlasses;
  }

  set waterGlasses(int value) {
    _waterDate = DateTime.now();
    _waterGlasses = value.clamp(0, 12).toInt();
  }

  List<DietLog> get todayDietLogs {
    final now = DateTime.now();
    return dietLogs
        .where((l) =>
            l.date.year == now.year && l.date.month == now.month && l.date.day == now.day)
        .toList();
  }

  List<ScanRecord> get scans => List.unmodifiable(_scans);
  ScanRecord? get latestScan => _scans.isEmpty ? null : _scans.first;
  int? get ageValue => int.tryParse(age);

  void setProfile({String? name, String? email, String? age, String? gender}) {
    if (name != null && name.trim().isNotEmpty) userName = name.trim();
    if (email != null && email.trim().isNotEmpty) userEmail = email.trim();
    if (age != null) this.age = age.trim().isEmpty ? '-' : age.trim();
    if (gender != null) this.gender = gender;
  }

  ScanRecord addScan({
    required String skinType,
    required List<String> problems,
    int? age,
    String? imagePath,
  }) {
    final record = ScanRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      date: DateTime.now(),
      skinType: skinType,
      problems: problems,
      age: age,
      imagePath: imagePath,
    );
    _scans.insert(0, record);
    return record;
  }

  // Contoh data awal supaya Riwayat dan Before–After tidak kosong saat demo.
  void _seed() {
    _scans.addAll([
      ScanRecord(
        id: 'demo-3',
        date: DateTime(2026, 10, 31),
        skinType: 'Berminyak',
        problems: ['Pori besar'],
      ),
      ScanRecord(
        id: 'demo-2',
        date: DateTime(2026, 10, 24),
        skinType: 'Berminyak',
        problems: ['Berjerawat'],
      ),
      ScanRecord(
        id: 'demo-1',
        date: DateTime(2026, 10, 17),
        skinType: 'Berminyak',
        problems: ['Kusam'],
      ),
    ]);
  }
}
