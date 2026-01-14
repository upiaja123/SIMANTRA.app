import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors (Blue Palette)
  static const Color primary = Color(
    0xFF2196F3,
  ); // Adjust based on Figma exact hex if needed
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFFBBDEFB);

  // Backgrounds
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Colors.white;
  static const Color white = Colors.white;

  // Text
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textLight = Color(0xFFB2BEC3);

  // Status Colors (Status-based flow)
  static const Color success = Color(0xFF00B894); // Tersedia/Lunas
  static const Color warning = Color(0xFFFDCB6E); // Menunggu
  static const Color danger = Color(0xFFFF7675); // Terisi/Ditolak
  static const Color info = Color(0xFF74B9FF); // Draft

  // Wave Gradient (Example)
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2196F3), Color(0xFF00BCD4)],
  );
}
