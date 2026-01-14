import 'package:flutter/material.dart';
import 'package:flutter_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_app/core/widgets/custom_footer.dart';
import 'package:go_router/go_router.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<  HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch data after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Banner with Background Image
            Stack(
              children: [
                Container(
                  height: 400,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/background.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  height: 400,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.black.withOpacity(0.6),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Sistem Informasi e-Pusara',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Manajemen Pemakaman Digital',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),
                       
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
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
                    imagePath: 'assets/images/tombstone.png',
                    onTap: () {
                      // context.push('/layanan/mobil-jenazah');
                    },
                  ),
                  _ServiceCard(
                    title: 'Informasi TPU',
                    imagePath: 'assets/images/tombstone.png',
                    onTap: () {
                      // context.push('/pemakaman');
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

