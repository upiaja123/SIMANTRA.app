import 'package:flutter/material.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:flutter_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_app/core/widgets/custom_footer.dart';

class KegiatanScreen extends StatelessWidget {
  const KegiatanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              color: AppColors.surface,
              child: const Column(
                children: [
                  Text(
                    'Kegiatan TPU',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                  SizedBox(height: 8),
                  Text('Jadwal dan aktivitas pemakaman',
                      style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),

            // Search Form (Placeholder)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text('Cari Kegiatan',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      TextFormField(
                          decoration: const InputDecoration(
                              labelText: 'Tanggal Kegiatan')),
                      const SizedBox(height: 8),
                      // Dropdown (Placeholder)
                      DropdownButtonFormField(
                        items: const [],
                        onChanged: (val) {},
                        decoration:
                            const InputDecoration(labelText: 'Lokasi TPU'),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                              child: ElevatedButton(
                                  onPressed: () {},
                                  child: const Text('Search'))),
                          const SizedBox(width: 8),
                          Expanded(
                              child: OutlinedButton(
                                  onPressed: () {},
                                  child: const Text('Clear'))),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 80),
            const CustomFooter(),
          ],
        ),
      ),
    );
  }
}
