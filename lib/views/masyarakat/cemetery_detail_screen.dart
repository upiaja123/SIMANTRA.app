import 'package:flutter/material.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:flutter_app/data/models/pemakaman_model.dart';
import 'package:flutter_app/viewmodels/masyarakat_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

class CemeteryDetailScreen extends StatefulWidget {
  final String id;
  const CemeteryDetailScreen({super.key, required this.id});

  @override
  State<CemeteryDetailScreen> createState() => _CemeteryDetailScreenState();
}

class _CemeteryDetailScreenState extends State<CemeteryDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<MasyarakatViewModel>().fetchLahanByPemakaman(widget.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Note: In a real app we might pass the object or find it by ID from the list
    // For simplicity, we assume the list in VM is still valid or we just show plots
    final vm = context.watch<MasyarakatViewModel>();
    final pemakaman = vm.pemakamanList.cast<Pemakaman?>().firstWhere(
          (p) => p?.id == widget.id,
          orElse: () => null,
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(pemakaman?.nama ?? 'Detail Pemakaman'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Info Section
          if (pemakaman != null)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.map, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Expanded(child: Text(pemakaman.alamat)),
                    ],
                  ),
                ],
              ),
            ),

          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Ketersediaan Lahan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Legend
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildLegendItem(AppColors.success, 'Tersedia'),
                _buildLegendItem(AppColors.danger, 'Terisi'),
                _buildLegendItem(AppColors.warning, 'Dipesan'),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Grid Lahan
          Expanded(
            child: vm.isLoading
                ? const Center(child: CircularProgressIndicator())
                : vm.lahanList.isEmpty
                    ? const Center(child: Text('Data lahan belum tersedia.'))
                    : GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1.0,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: vm.lahanList.length,
                        itemBuilder: (context, index) {
                          final lahan = vm.lahanList[index];
                          return InkWell(
                            onTap: lahan.isAvailable
                                ? () {
                                    // Navigate to Booking Form
                                    context.push('/booking', extra: lahan);
                                    /* ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(
                                              'Pilih Lahan ${lahan.blok}-${lahan.nomor}')),
                                    ); */
                                  }
                                : null,
                            child: Container(
                              decoration: BoxDecoration(
                                color: _getStatusColor(lahan.status),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '${lahan.blok}-${lahan.nomor}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    lahan.tipe,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'tersedia':
        return AppColors.success;
      case 'terisi':
        return AppColors.danger;
      case 'dipesan':
        return AppColors.warning;
      default:
        return Colors.grey;
    }
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(label),
      ],
    );
  }
}
