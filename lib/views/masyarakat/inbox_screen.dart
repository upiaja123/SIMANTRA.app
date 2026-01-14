import 'package:flutter/material.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:flutter_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_app/core/widgets/custom_footer.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data
    final List<Map<String, String>> requests = [
      {'resi': 'REQ001', 'nama': 'Alm. Budi Santoso', 'status': 'Diterima'},
      {'resi': 'REQ002', 'nama': 'Alm. Siti Aminah', 'status': 'Menunggu'},
    ];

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
                    'Inbox / Permohonan',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                  SizedBox(height: 8),
                  Text('Daftar transaksi permohonan layanan',
                      style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('No. Resi')),
                        DataColumn(label: Text('Nama Almarhum')),
                        DataColumn(label: Text('Status')),
                        DataColumn(label: Text('Aksi')),
                      ],
                      rows: requests.map((item) {
                        return DataRow(cells: [
                          DataCell(Text(item['resi']!)),
                          DataCell(Text(item['nama']!)),
                          DataCell(Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                                color: item['status'] == 'Diterima'
                                    ? AppColors.success
                                    : AppColors.warning,
                                borderRadius: BorderRadius.circular(12)),
                            child: Text(item['status']!,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12)),
                          )),
                          DataCell(IconButton(
                              icon: const Icon(Icons.visibility),
                              onPressed: () {})),
                        ]);
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ),
            const CustomFooter(),
          ],
        ),
      ),
    );
  }
}
