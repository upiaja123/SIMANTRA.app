import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_app/data/models/pemakaman_model.dart';

class MasyarakatViewModel extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Pemakaman> _pemakamanList = [];
  List<Pemakaman> get pemakamanList => _pemakamanList;

  List<LahanMakam> _lahanList = [];
  List<LahanMakam> get lahanList => _lahanList;

  // Fetch all cemeteries
  Future<void> fetchPemakaman() async {
    _isLoading = true;
    notifyListeners();

    try {
      final List<dynamic> response = await _supabase
          .from('pemakaman')
          .select()
          .order('nama', ascending: true);

      _pemakamanList = response
          .map((json) => Pemakaman.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint('Error fetching pemakaman: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch plots for a specific cemetery
  Future<void> fetchLahanByPemakaman(String pemakamanId) async {
    _isLoading = true;
    _lahanList = []; // Reset previous
    notifyListeners();

    try {
      final List<dynamic> response = await _supabase
          .from('lahan_makam')
          .select()
          .eq('pemakaman_id', pemakamanId)
          .order('blok', ascending: true)
          .order('nomor', ascending: true);

      _lahanList = response.map((json) => LahanMakam.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching lahan: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
