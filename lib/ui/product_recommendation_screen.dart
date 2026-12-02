import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'app_session.dart';
import 'skic_local.dart';
import 'skin_labels.dart';
import 'age_input_sheet.dart';
import 'app_theme.dart';

/// Rekomendasi produk dari katalog SKIC (dihitung di aplikasi), berdasarkan scan terakhir.
class ProductRecommendationScreen extends StatefulWidget {
  final ScanRecord? record;
  ProductRecommendationScreen({super.key, this.record});

  @override
  State<ProductRecommendationScreen> createState() =>
      _ProductRecommendationScreenState();
}

class _ProductRecommendationScreenState extends State<ProductRecommendationScreen> {
  ScanRecord? _scan;
  Future<RecommendResult>? _future;

  @override
  void initState() {
    super.initState();
    _scan = widget.record ?? AppSession.instance.latestScan;
    _load();
  }

  void _load() {
    final s = _scan;
    if (s == null || s.problems.isEmpty) {
      _future = null;
      return;
    }
    _future = Future.value(recommendLocal(s.skinType, s.problems));
  }

  String _title(String text) => text
      .split(' ')
      .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
      .join(' ');

  /// Membuka link Shopee produk bila ada; jika tidak, pencarian Shopee dari nama produk.
  Future<void> _openShopee(RecommendedProduct p) async {
    final direct = p.shopeeUrl;
    final uri = (direct != null && Uri.tryParse(direct) != null)
        ? Uri.parse(direct)
        : Uri.parse(
            'https://shopee.co.id/search?keyword=${Uri.encodeQueryComponent('${p.brand} ${p.produk}')}');
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tidak bisa membuka Shopee')),
      );
    }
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
                title: 'Rekomendasi produk',
                subtitle: 'Sesuai hasil scan terakhirmu.',
              ),
              SizedBox(height: 18),
              if (_scan == null)
                _buildNoScan()
              else ...[
                _buildProfile(_scan!),
                SizedBox(height: 16),
                if (_future == null)
                  _buildMessage(Icons.check_circle_outline,
                      'Tidak ada masalah kulit terdeteksi, jadi belum ada rekomendasi produk khusus.')
                else
                  FutureBuilder<RecommendResult>(
                    future: _future,
                    builder: (context, snap) {
                      if (snap.connectionState != ConnectionState.done) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 40),
                          child: Center(
                            child: CircularProgressIndicator(color: AppColors.coral),
                          ),
                        );
                      }
                      final result = snap.data!;
                      if (result.items.isEmpty) {
                        return _buildMessage(Icons.search_off_rounded,
                            result.catatan ?? 'Belum ada produk yang cocok.');
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (result.catatan != null) ...[
                            _buildNote(result.catatan!),
                            SizedBox(height: 12),
                          ],
                          for (final p in result.items) ...[
                            _buildProductCard(p),
                            SizedBox(height: 14),
                          ],
                        ],
                      );
                    },
                  ),
              ],
              SizedBox(height: 8),
              Text(
                'Rekomendasi bersifat edukasi. Harga dan stok dicek langsung di Shopee; pembelian dilakukan di Shopee, bukan di SkinBalance.',
                style: TextStyle(fontSize: 11.5, color: Colors.black45, height: 1.45),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfile(ScanRecord s) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Pill(s.skinType,
            icon: Icons.water_drop_outlined,
            background: AppColors.coral,
            foreground: Colors.white),
        for (final p in s.problems) Pill(p),
      ],
    );
  }

  /// Foto produk; bila kosong, gagal dimuat, atau sedang memuat, tampil ikon/indikator.
  Widget _buildProductImage(String? url) {
    final fallback = Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        gradient: kHeroGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(Icons.spa_rounded, color: AppColors.coralDark),
    );
    if (url == null) return fallback;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        url,
        width: 64,
        height: 64,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return SizedBox(
            width: 64,
            height: 64,
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: AppColors.coral),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductCard(RecommendedProduct p) {
    return SoftCard(
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProductImage(p.imageUrl),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_title(p.brand),
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: AppColors.coral)),
                    SizedBox(height: 2),
                    Text(_title(p.produk),
                        style: TextStyle(
                            fontSize: 14.5, fontWeight: FontWeight.w800, height: 1.3)),
                    SizedBox(height: 4),
                    Text('${p.ukuran} · rilis ${p.tahunRilis}',
                        style: TextStyle(fontSize: 12, color: AppColors.inkSoft)),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Pill(_title(p.jenisProduk)),
              Pill('Bahan aktif: ${_title(p.bahanAktif)}',
                  background: AppColors.sageSoft, foreground: AppColors.sage),
              Pill(p.masalahKulit.split(', ').map(displayLabel).join(', '),
                  background: Color(0xFFF6EFEB), foreground: AppColors.inkSoft),
            ],
          ),
          SizedBox(height: 16),
          SecondaryButton(
            label: p.shopeeUrl != null ? 'Lihat di Shopee' : 'Cari di Shopee',
            icon: Icons.open_in_new_rounded,
            onPressed: () => _openShopee(p),
          ),
        ],
      ),
    );
  }

  Widget _buildNote(String text) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.amberSoft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(text,
          style: TextStyle(fontSize: 12.5, color: AppColors.amber, height: 1.4)),
    );
  }

  Widget _buildMessage(IconData icon, String text) {
    return SoftCard(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(icon, size: 40, color: AppColors.coral),
          SizedBox(height: 12),
          Text(text,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.5, color: AppColors.inkSoft, height: 1.45)),
        ],
      ),
    );
  }

  Widget _buildNoScan() {
    return SoftCard(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(Icons.face_retouching_natural, size: 40, color: AppColors.coral),
          SizedBox(height: 12),
          Text('Belum ada hasil scan',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          SizedBox(height: 6),
          Text('Scan wajah dulu agar produk dicocokkan dengan kondisi kulitmu.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: AppColors.inkSoft, height: 1.45)),
          SizedBox(height: 16),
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
