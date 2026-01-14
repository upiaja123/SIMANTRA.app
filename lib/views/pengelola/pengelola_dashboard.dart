import 'package:flutter/material.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:flutter_app/viewmodels/pengelola_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_app/viewmodels/auth_viewmodel.dart'; // For logout
import 'package:supabase_flutter/supabase_flutter.dart';

class PengelolaDashboard extends StatefulWidget {
  const PengelolaDashboard({super.key});

  @override
  State<PengelolaDashboard> createState() => _PengelolaDashboardState();
}

class _PengelolaDashboardState extends State<PengelolaDashboard> {
  @override
  void initState() {
    super.initState();
    // Check if logged in
    if (Supabase.instance.client.auth.currentUser == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go('/login');
      });
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PengelolaViewModel>().fetchIncomingBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PengelolaViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Pengelola'),
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthViewModel>().logout();
              context.go('/login');
            },
          )
        ],
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: vm.pemesananList.length,
              itemBuilder: (context, index) {
                final item = vm.pemesananList[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ExpansionTile(
                    title: Text('Pesanan #${item.id.substring(0, 8)}'),
                    subtitle: Text(
                      '${item.jenazah?['nama'] ?? 'Tanpa Nama'} - ${DateFormat('dd MMM yyyy').format(item.tanggalPesan)}',
                    ),
                    trailing: _buildStatusChip(item.status),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Pemesan: ${item.user?['full_name'] ?? '-'}'),
                            Text(
                                'Lahan: Blok ${item.lahan?['blok']} No ${item.lahan?['nomor']}'),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                if (item.status == 'menunggu_dokumen')
                                  ElevatedButton.icon(
                                    icon: const Icon(Icons.check),
                                    label: const Text('Verifikasi Dokumen'),
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary),
                                    onPressed: () {
                                      // In real app, view document first
                                      // For now, shortcut to next step
                                      context
                                          .read<PengelolaViewModel>()
                                          .updateStatus(
                                              item.id, 'menunggu_validasi');
                                    },
                                  ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status) {
      case 'selesai':
        color = AppColors.success;
        break;
      case 'ditolak':
        color = AppColors.danger;
        break;
      case 'menunggu_dokumen':
        color = AppColors.warning;
        break;
      default:
        color = Colors.grey;
    }
    return Chip(
      label: Text(status.replaceAll('_', ' '),
          style: const TextStyle(color: Colors.white, fontSize: 12)),
      backgroundColor: color,
      padding: EdgeInsets.zero,
    );
  }
}
