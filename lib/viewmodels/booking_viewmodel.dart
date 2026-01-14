import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_app/data/models/pemakaman_model.dart';

class BookingViewModel extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Form Data
  final formKey = GlobalKey<FormState>();
  final namaJenazahController = TextEditingController();
  final nikJenazahController = TextEditingController();
  DateTime? tanggalLahir;
  DateTime? tanggalWafat;
  String? selectedAgama;
  String? selectedJenisKelamin;

  // Selected Plot
  LahanMakam? selectedLahan;

  void setSelectedLahan(LahanMakam lahan) {
    selectedLahan = lahan;
    notifyListeners();
  }

  Future<String?> submitBooking(String userId) async {
    if (selectedLahan == null) {
      _errorMessage = 'Lahan belum dipilih';
      notifyListeners();
      return null;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Insert Jenazah
      final jenazahRes = await _supabase
          .from('jenazah')
          .insert({
            'nama': namaJenazahController.text,
            'nik': nikJenazahController.text,
            'tanggal_lahir': tanggalLahir?.toIso8601String(),
            'tanggal_wafat': tanggalWafat?.toIso8601String() ??
                DateTime.now().toIso8601String(),
            'jenis_kelamin': selectedJenisKelamin,
            'agama': selectedAgama,
            'ahli_waris_id': userId,
          })
          .select()
          .single();

      final jenazahId = jenazahRes['id'];

      // 2. Create Booking (Pemesanan)
      final bookingRes = await _supabase
          .from('pemesanan')
          .insert({
            'user_id': userId,
            'lahan_id': selectedLahan!.id,
            'jenazah_id': jenazahId,
            'status': 'menunggu_dokumen',
            'total_bayar': selectedLahan!.harga,
          })
          .select()
          .single();

      // 3. Update Lahan Status
      await _supabase.from('lahan_makam').update({
        'status': 'dipesan' // Reserved temporarily
      }).eq('id', selectedLahan!.id);

      notifyListeners();
      return bookingRes['id'] as String;
    } catch (e) {
      _errorMessage = 'Gagal memproses pemesanan: $e';
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
