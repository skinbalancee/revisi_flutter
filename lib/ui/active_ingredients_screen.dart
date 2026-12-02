import 'package:flutter/material.dart';
import 'app_session.dart';
import 'skin_knowledge.dart';
import 'app_theme.dart';
import 'product_recommendation_screen.dart';

/// Informasi bahan aktif. Memakai 16 bahan di katalog SKIC; yang relevan dengan scan terakhir tampil dulu.
class ActiveIngredientsScreen extends StatelessWidget {
  ActiveIngredientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final latest = AppSession.instance.latestScan;
    final relevant = latest == null
        ? <IngredientInfo>[]
        : ingredientsFor(latest.skinType, latest.problems);
    final others = kAllIngredients
        .where((i) => !relevant.any((r) => r.name == i.name))
        .toList();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeader(
                title: 'Bahan aktif',
                subtitle: 'Kenali fungsi dan cara pakai yang aman.',
              ),
              SizedBox(height: 18),
              if (latest != null) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Pill(latest.skinType,
                        icon: Icons.water_drop_outlined,
                        background: AppColors.coral,
                        foreground: Colors.white),
                    for (final p in latest.problems) Pill(p),
                  ],
                ),
                SizedBox(height: 18),
                Text('Cocok untuk kondisimu',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                SizedBox(height: 12),
                for (final i in relevant) ...[
                  _card(i, highlight: true),
                  SizedBox(height: 12),
                ],
                SizedBox(height: 12),
                Text('Bahan lainnya',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                SizedBox(height: 12),
              ],
              for (final i in others) ...[
                _card(i),
                SizedBox(height: 12),
              ],
              SizedBox(height: 8),
              PrimaryButton(
                label: 'Lihat rekomendasi produk',
                icon: Icons.shopping_bag_outlined,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductRecommendationScreen()),
                ),
              ),
              SizedBox(height: 14),
              Text(
                'Informasi bersifat edukasi. Lakukan patch test sebelum memakai bahan baru.',
                style: TextStyle(fontSize: 11.5, color: Colors.black45, height: 1.45),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(IngredientInfo i, {bool highlight = false}) {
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
              gradient: highlight ? kBrandGradient : kHeroGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Icons.science_outlined,
                color: highlight ? Colors.white : AppColors.coralDark, size: 22),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(i.name,
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
                SizedBox(height: 3),
                Text(i.benefit,
                    style: TextStyle(
                        fontSize: 12.5, color: AppColors.inkSoft, height: 1.4)),
                SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline_rounded, size: 14, color: AppColors.amber),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(i.note,
                          style: TextStyle(
                              fontSize: 11.5, color: AppColors.amber, height: 1.4)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
