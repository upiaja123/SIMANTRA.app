import 'package:flutter/material.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:flutter_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_app/core/widgets/custom_footer.dart';
import 'package:go_router/go_router.dart';

class LayananScreen extends StatelessWidget {
  const LayananScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner / Title
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              color: AppColors.surface,
              child: const Column(
                children: [
                  Text(
                    'Layanan Kami',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                  SizedBox(height: 8),
                  Text('Pilihlah layanan yang Anda butuhkan',
                      style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24.0),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.8,
                children: [
                  _ServiceCard(
                    title: 'Pemakaman Baru',
                    imagePath: 'assets/images/tombstone.png',
                    onTap: () {
                      _showPersyaratanDialog(context);
                    },
                  ),
                  _ServiceCard(
                    title: 'Her Registrasi & Pencarian',
                    imagePath: 'assets/images/tombstone.png',
                    onTap: () {
                      // context.push('/layanan/search-makam');
                    },
                  ),
                  _ServiceCard(
                    title: 'Mobil Jenazah',
                    imagePath:
                        'assets/images/tombstone.png', // Swap if specific icon exists
                    onTap: () {
                      // context.push('/layanan/mobil-jenazah');
                    },
                  ),
                  _ServiceCard(
                    title: 'Info TPU',
                    imagePath: 'assets/images/tpu_icon.png',
                    onTap: () {
                      // context.push('/layanan/info-tpu');
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),
            const CustomFooter(),
          ],
        ),
      ),
    );
  }

  void _showPersyaratanDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('INFO PERSYARATAN'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('1. PENDAFTAR MEMILIKI KTP YANG SAH'),
              Text('2. MEMILIKI NOMOR HP DAN EMAIL UNTUK VALIDASI'),
              Text('3. MEMILIH LOKASI TAMAN PEMAKAMAN UMUM'),
              Text('4. DOKUMEN YANG HARUS DISIAPKAN:'),
              Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('- KTP ALMARHUM'),
                    Text('- KTP AHLI WARIS/PEMOHON'),
                    Text('- SURAT KETERANGAN KEMATIAN'),
                  ],
                ),
              ),
              Text('5. MEMBAYAR BIAYA PEMAKAMAN SETELAH PROSES PEMAKAMAN'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.push('/masyarakat/booking_screen');
            },
            child: const Text('Lanjutkan'),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback onTap;

  const _ServiceCard(
      {required this.title, required this.imagePath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(imagePath, height: 80, fit: BoxFit.contain),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
