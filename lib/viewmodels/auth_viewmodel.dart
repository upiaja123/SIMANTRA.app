import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserProfile {
  final String id;
  final String email;
  final String fullName;
  final String? nik;
  final String? phone;
  final String role; // 'masyarakat', 'pengelola'

  UserProfile({
    required this.id,
    required this.email,
    required this.fullName,
    this.nik,
    this.phone,
    required this.role,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      email: json['email'] ?? '',
      fullName: json['full_name'] ?? '',
      nik: json['nik'],
      phone: json['phone'],
      role: json['role'] ?? 'masyarakat',
    );
  }
}

class AuthViewModel extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  UserProfile? _userProfile;
  UserProfile? get userProfile => _userProfile;

  Future<void> login(String nik, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Construct email from NIK for Supabase Auth
      final email = '$nik@epusara.com';

      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        _errorMessage = 'Login gagal. Periksa KTP dan password.';
      } else {
        await _fetchProfile(response.user!.id);
      }
    } on AuthException catch (e) {
      if (e.message.contains('Invalid login credentials')) {
        _errorMessage = 'KTP atau password salah.';
      } else {
        _errorMessage = e.message;
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan tidak terduga: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _fetchProfile(String userId) async {
    try {
      final data =
          await _supabase.from('profiles').select().eq('id', userId).single();
      _userProfile = UserProfile.fromJson(data);
    } catch (e) {
      debugPrint('Error fetching profile: $e');
      // Fallback
      _userProfile = UserProfile(
          id: userId, email: '', fullName: 'User', role: 'masyarakat');
    }
  }

  Future<void> register({
    required String nik,
    required String password,
    required String fullName,
    required String phone,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final email = '$nik@epusara.com';

      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName},
      );

      if (response.user != null) {
        // Insert into profiles table
        await _supabase.from('profiles').insert({
          'id': response.user!.id,
          'email': email,
          'nik': nik,
          'full_name': fullName,
          'phone': phone,
          'role': 'masyarakat',
        });
      } else {
        _errorMessage = 'Registrasi gagal.';
      }
    } on AuthException catch (e) {
      if (e.message.contains('User already registered')) {
        _errorMessage = 'No. KTP ini sudah terdaftar.';
      } else {
        _errorMessage = e.message;
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan sistem: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _supabase.auth.signOut();
    _userProfile = null;
    notifyListeners();
  }
}
