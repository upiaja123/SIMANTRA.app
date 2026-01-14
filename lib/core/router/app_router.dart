import 'package:go_router/go_router.dart';
import 'package:flutter_app/views/auth/login_screen.dart';
import 'package:flutter_app/views/auth/register_screen.dart';

import 'package:flutter_app/views/masyarakat/home_screen.dart';
import 'package:flutter_app/views/masyarakat/cemetery_detail_screen.dart';
import 'package:flutter_app/views/masyarakat/booking_screen.dart';
import 'package:flutter_app/views/masyarakat/upload_document_screen.dart';
import 'package:flutter_app/views/pengelola/pengelola_dashboard.dart';
import 'package:flutter_app/data/models/pemakaman_model.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/viewmodels/auth_viewmodel.dart';
import 'package:flutter_app/views/layanan_screen.dart';
import 'package:flutter_app/views/kegiatan_screen.dart';
import 'package:flutter_app/views/masyarakat/inbox_screen.dart';
import 'package:flutter_app/views/masyarakat/transaksi_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authVM = Provider.of<AuthViewModel>(context, listen: false);
      final isLoggedIn = Supabase.instance.client.auth.currentUser != null;

      final path = state.uri.toString();
      final isLoggingIn = path == '/login';
      final isRegistering = path == '/register';
      final isPublicRoute = path == '/' ||
          path == '/home' ||
          path == '/layanan' ||
          path == '/kegiatan' ||
          path.startsWith('/cemetery') ||
          isLoggingIn ||
          isRegistering;

      // 1. If trying to access protected route (booking, pengelola, upload) without login -> redirect to login
      if (!isLoggedIn && !isPublicRoute) {
        return '/login';
      }

      // 2. If logged in & trying to access auth pages -> redirect based on role
      if (isLoggedIn && (isLoggingIn || isRegistering)) {
        if (authVM.userProfile?.role == 'pengelola') {
          return '/pengelola';
        }
        return '/'; // Back to Home
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
          path: '/layanan', builder: (context, state) => const LayananScreen()),
      GoRoute(
          path: '/kegiatan',
          builder: (context, state) => const KegiatanScreen()),
      GoRoute(path: '/inbox', builder: (context, state) => const InboxScreen()),
      GoRoute(
          path: '/transaksi',
          builder: (context, state) => const TransaksiScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/cemetery/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return CemeteryDetailScreen(id: id);
        },
      ),
      GoRoute(
        path: '/booking',
        builder: (context, state) {
          final lahan = state.extra as LahanMakam;
          return BookingScreen(lahan: lahan);
        },
      ),
      GoRoute(
        path: '/pengelola',
        builder: (context, state) => const PengelolaDashboard(),
      ),
      GoRoute(
        path: '/upload-document/:bookingId',
        builder: (context, state) {
          final bookingId = state.pathParameters['bookingId']!;
          return UploadDocumentScreen(bookingId: bookingId);
        },
      ),
    ],
  );
}
