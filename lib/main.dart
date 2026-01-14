import 'package:flutter/material.dart';
import 'package:flutter_app/core/router/app_router.dart';
import 'package:flutter_app/core/theme/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_app/core/constants/app_constants.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/viewmodels/auth_viewmodel.dart';
import 'package:flutter_app/viewmodels/masyarakat_viewmodel.dart';
import 'package:flutter_app/viewmodels/booking_viewmodel.dart';
import 'package:flutter_app/viewmodels/pengelola_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );

  runApp(const EPusaraApp());
}

class EPusaraApp extends StatelessWidget {
  const EPusaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => Supabase.instance.client),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => MasyarakatViewModel()),
        ChangeNotifierProvider(create: (_) => BookingViewModel()),
        ChangeNotifierProvider(create: (_) => PengelolaViewModel()),
      ],
      child: MaterialApp.router(
        title: 'e-Pusara',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
