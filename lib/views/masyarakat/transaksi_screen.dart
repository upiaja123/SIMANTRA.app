import 'package:flutter/material.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:flutter_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_app/core/widgets/custom_footer.dart';

class TransaksiScreen extends StatelessWidget {
  const TransaksiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data
    final List<Map<String, String>> transactions = [
      {
        'resi': 'TRX001',
        'nama': 'Alm. Budi Santoso',
        'total': 'Rp 5.000.000',
        'status': 'Lunas',
        'tanggal': '2023-10-01'
      },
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
                    'Riwayat Transaksi',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                  SizedBox(height: 8),
                  Text('Daftar pembayaran retribusi & layanan',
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
                        DataColumn(label: Text('Total')),
                        DataColumn(label: Text('Tgl Bayar')),
                        DataColumn(label: Text('Status')),
                      ],
                      rows: transactions.map((item) {
                        return DataRow(cells: [
                          DataCell(Text(item['resi']!)),
                          DataCell(Text(item['nama']!)),
                          DataCell(Text(item['total']!)),
                          DataCell(Text(item['tanggal']!)),
                          DataCell(Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                                color: AppColors.success,
                                borderRadius: BorderRadius.circular(12)),
                            child: Text(item['status']!,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12)),
                          )),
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
