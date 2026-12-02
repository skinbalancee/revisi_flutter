import 'package:flutter/material.dart';
import 'app_session.dart';
import 'lifestyle_tips.dart';
import 'app_theme.dart';
import 'lifestyle_widgets.dart';

/// Pola makan: catatan makan + air putih harian + tips sesuai jenis dan masalah kulit.
class DietPatternScreen extends StatefulWidget {
  DietPatternScreen({super.key});

  @override
  State<DietPatternScreen> createState() => _DietPatternScreenState();
}

class _DietPatternScreenState extends State<DietPatternScreen> {
  static const _meals = ['Sarapan', 'Makan siang', 'Makan malam', 'Camilan'];
  static const _mealIcons = {
    'Sarapan': Icons.free_breakfast_outlined,
    'Makan siang': Icons.lunch_dining_outlined,
    'Makan malam': Icons.dinner_dining_outlined,
    'Camilan': Icons.bakery_dining_outlined,
  };
  static const int _glassTarget = 8;

  String _selectedMeal = 'Sarapan';
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _add() {
    final note = _noteController.text.trim();
    if (note.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Isi makanan dan minuman dulu')),
      );
      return;
    }
    AppSession.instance.addDietLog(
      DietLog(date: DateTime.now(), mealTime: _selectedMeal, note: note),
    );
    setState(() => _noteController.clear());
    FocusScope.of(context).unfocus();
  }

  void _setGlass(int index) {
    final s = AppSession.instance;
    final current = s.waterGlasses;
    setState(() {
      // Ketuk gelas terakhir yang terisi untuk mengurangi satu.
      s.waterGlasses = (index + 1 == current) ? index : index + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = AppSession.instance;
    final today = s.todayDietLogs;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeader(
                title: 'Pola makan',
                subtitle: 'Catat makan dan minummu setiap hari.',
              ),
              SizedBox(height: 20),
              _buildHero(today.length, s.waterGlasses),
              SizedBox(height: 16),
              _buildWater(s.waterGlasses),
              SizedBox(height: 16),
              _buildMealInput(),
              SizedBox(height: 16),
              _buildTodayList(today),
              SizedBox(height: 24),
              LifestyleTipsSection(kind: TipKind.makan),
              if (s.latestScan == null) ...[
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

  Widget _buildHero(int meals, int glasses) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF86BFA3), Color(0xFF4F8A6D)],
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
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 26,
            top: 24,
            child: Icon(Icons.eco_rounded,
                size: 44, color: Colors.white.withValues(alpha: 0.85)),
          ),
          Positioned(
            right: 78,
            top: 78,
            child: Icon(Icons.restaurant_rounded,
                size: 22, color: Colors.white.withValues(alpha: 0.6)),
          ),
          Padding(
            padding: EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hari ini',
                    style: TextStyle(
                        fontSize: 13, color: Colors.white.withValues(alpha: 0.85))),
                SizedBox(height: 4),
                Text('$meals catatan makan',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.water_drop_rounded, size: 15, color: Colors.white),
                      SizedBox(width: 6),
                      Text('$glasses / $_glassTarget gelas air putih',
                          style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWater(int glasses) {
    final liters = glasses * 0.25;
    return SoftCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: SectionLabel('Air putih hari ini')),
              Text('${liters.toStringAsFixed(2)} L',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.sage)),
            ],
          ),
          SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < _glassTarget; i++)
                GestureDetector(
                  onTap: () => _setGlass(i),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 160),
                    width: 34,
                    height: 44,
                    decoration: BoxDecoration(
                      color: i < glasses ? AppColors.sageSoft : Color(0xFFF6EFEB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      i < glasses
                          ? Icons.water_drop_rounded
                          : Icons.water_drop_outlined,
                      size: 20,
                      color: i < glasses ? AppColors.sage : Color(0xFFBDB0AA),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 10),
          Text('1 gelas ≈ 250 ml. Ketuk gelas untuk mencatat.',
              style: TextStyle(fontSize: 11.5, color: AppColors.inkSoft)),
        ],
      ),
    );
  }

  Widget _buildMealInput() {
    return SoftCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel('Catat makanan'),
          SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final m in _meals)
                Pill(
                  m,
                  icon: _mealIcons[m],
                  background: _selectedMeal == m ? AppColors.coral : Color(0xFFF6EFEB),
                  foreground: _selectedMeal == m ? Colors.white : AppColors.ink,
                  onTap: () => setState(() => _selectedMeal = m),
                ),
            ],
          ),
          SizedBox(height: 16),
          TextField(
            controller: _noteController,
            decoration: InputDecoration(
              hintText: 'mis. nasi, sayur, ikan, air putih',
              prefixIcon: Icon(Icons.edit_outlined),
            ),
          ),
          SizedBox(height: 14),
          PrimaryButton(
            label: 'Tambah catatan',
            icon: Icons.add_rounded,
            onPressed: _add,
          ),
        ],
      ),
    );
  }

  Widget _buildTodayList(List<DietLog> today) {
    return SoftCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel('Catatan hari ini'),
          SizedBox(height: 12),
          if (today.isEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: Color(0xFFF8F2EE),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Icon(Icons.restaurant_menu_rounded,
                      color: AppColors.coral, size: 28),
                  SizedBox(height: 8),
                  Text('Belum ada catatan hari ini',
                      style: TextStyle(fontSize: 13, color: AppColors.inkSoft)),
                ],
              ),
            )
          else
            for (int i = 0; i < today.length; i++) ...[
              if (i > 0) SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.blush,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(_mealIcons[today[i].mealTime] ?? Icons.restaurant,
                        color: AppColors.coral, size: 20),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(today[i].mealTime,
                            style: TextStyle(
                                fontSize: 12, color: AppColors.inkSoft)),
                        SizedBox(height: 2),
                        Text(today[i].note,
                            style: TextStyle(
                                fontSize: 13.5, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close_rounded, size: 18, color: AppColors.inkSoft),
                    onPressed: () => setState(
                        () => AppSession.instance.removeDietLog(today[i])),
                  ),
                ],
              ),
            ],
        ],
      ),
    );
  }
}
