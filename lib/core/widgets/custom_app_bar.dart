import 'package:flutter/material.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:flutter_app/viewmodels/auth_viewmodel.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final isLoggedIn = user != null;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      titleSpacing: 0,
      leadingWidth: 120, // Adjust for logo
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          'assets/images/logo_epusara.png',
          fit: BoxFit.contain,
        ),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _buildNavTextButton(context, 'Home', '/'),
          const SizedBox(width: 8),
          _buildNavTextButton(context, 'Layanan', '/layanan'),
          const SizedBox(width: 8),
          _buildNavTextButton(context, 'Kegiatan', '/kegiatan'),
          const SizedBox(width: 8),
        ],
      ),
      actions: [
        if (isLoggedIn) ...[
          PopupMenuButton<String>(
            icon: Row(
              children: [
                const Icon(Icons.account_circle, color: AppColors.primary),
                const SizedBox(width: 4),
                Text(
                  'Akun',
                  style: const TextStyle(
                      color: AppColors.primary, fontWeight: FontWeight.bold),
                ),
                const Icon(Icons.arrow_drop_down, color: AppColors.primary),
              ],
            ),
            onSelected: (value) async {
              if (value == 'logout') {
                _showLogoutDialog(context);
              } else if (value == 'inbox') {
                // context.push('/inbox');
              } else if (value == 'transaksi') {
                // context.push('/transaksi');
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'inbox',
                child: Text('Inbox'),
              ),
              const PopupMenuItem(
                value: 'transaksi',
                child: Text('Transaksi'),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Text('Keluar'),
              ),
            ],
          ),
          const SizedBox(width: 16),
        ] else ...[
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: TextButton(
              onPressed: () => context.push('/login'),
              child: const Text(
                'Masuk',
                style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ),
          ),
        ]
      ],
    );
  }

  Widget _buildNavTextButton(BuildContext context, String label, String route) {
    return TextButton(
      onPressed: () {
        // Simple GoRouter navigation
        context.go(route);
      },
      child: Text(
        label,
        style: const TextStyle(color: AppColors.textPrimary),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Apakah Anda Yakin akan keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context); // Close dialog
              await context.read<AuthViewModel>().logout();
              if (context.mounted) context.go('/');
            },
            child: const Text('Oke'),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
