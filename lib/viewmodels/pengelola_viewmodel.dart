import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_app/data/models/pemesanan_model.dart';

class PengelolaViewModel extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Pemesanan> _pemesananList = [];
  List<Pemesanan> get pemesananList => _pemesananList;

  Future<void> fetchIncomingBookings() async {
    _isLoading = true;
    notifyListeners();

    try {
      final List<dynamic> response = await _supabase
          .from('pemesanan')
          .select('*, lahan_makam(*), jenazah(*), profiles(*)')
          .order('tanggal_pesan', ascending: false);

      _pemesananList =
          response.map((json) => Pemesanan.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching bookings: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateStatus(String id, String newStatus) async {
    try {
      await _supabase
          .from('pemesanan')
          .update({'status': newStatus}).eq('id', id);

      // Update local state locally to avoid refetch
      final index = _pemesananList.indexWhere((p) => p.id == id);
      if (index != -1) {
        // Re-fetch is safer for data consistency usually, but here we just notify
        fetchIncomingBookings();
      }
    } catch (e) {
      debugPrint('Error updating status: $e');
      rethrow;
    }
  }
}
