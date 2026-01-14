import 'package:flutter/material.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:flutter_app/data/models/pemakaman_model.dart';
import 'package:flutter_app/viewmodels/booking_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BookingScreen extends StatefulWidget {
  final LahanMakam lahan;
  const BookingScreen({super.key, required this.lahan});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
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
      if (mounted) {
        context.read<BookingViewModel>().setSelectedLahan(widget.lahan);
      }
    });
  }

  Future<void> _selectDate(BuildContext context, bool isBirthDate) async {
    final vm = context.read<BookingViewModel>();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        if (isBirthDate) {
          vm.tanggalLahir = picked;
        } else {
          vm.tanggalWafat = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<BookingViewModel>();
    final user = Supabase.instance.client.auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pemesanan'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: vm.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Info Lahan
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.primary),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, color: AppColors.primary),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Blok ${widget.lahan.blok} - No. ${widget.lahan.nomor}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Tipe: ${widget.lahan.tipe}',
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.textSecondary),
                        ),
                        Text(
                          'Harga: Rp ${NumberFormat("#,##0", "id_ID").format(widget.lahan.harga)}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Data Jenazah',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: vm.namaJenazahController,
                decoration:
                    const InputDecoration(labelText: 'Nama Lengkap Jenazah'),
                validator: (val) => val!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: vm.nikJenazahController,
                decoration: const InputDecoration(labelText: 'NIK Jenazah'),
                keyboardType: TextInputType.number,
                validator: (val) => val!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Jenis Kelamin'),
                initialValue: vm.selectedJenisKelamin,
                items: const [
                  DropdownMenuItem(
                      value: 'Laki-laki', child: Text('Laki-laki')),
                  DropdownMenuItem(
                      value: 'Perempuan', child: Text('Perempuan')),
                ],
                onChanged: (val) => vm.selectedJenisKelamin = val,
                validator: (val) => val == null ? 'Pilih jenis kelamin' : null,
              ),
              const SizedBox(height: 16),

              // Dates
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => _selectDate(context, true),
                      child: InputDecorator(
                        decoration:
                            const InputDecoration(labelText: 'Tanggal Lahir'),
                        child: Text(
                          vm.tanggalLahir != null
                              ? DateFormat('dd/MM/yyyy')
                                  .format(vm.tanggalLahir!)
                              : 'Pilih Tanggal',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InkWell(
                      onTap: () => _selectDate(context, false),
                      child: InputDecorator(
                        decoration:
                            const InputDecoration(labelText: 'Tanggal Wafat'),
                        child: Text(
                          vm.tanggalWafat != null
                              ? DateFormat('dd/MM/yyyy')
                                  .format(vm.tanggalWafat!)
                              : 'Pilih Tanggal',
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: vm.isLoading
                      ? null
                      : () async {
                          if (vm.formKey.currentState!.validate()) {
                            if (user == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Anda harus login')));
                              return;
                            }
                            final bookingId = await vm.submitBooking(user.id);
                            if (context.mounted) {
                              if (vm.errorMessage != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(vm.errorMessage!)));
                              } else {
                                // Success Dialog
                                showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title: const Text('Berhasil'),
                                    content: const Text(
                                        'Pemesanan dibuat. Silakan upload dokumen.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          context.pop(); // Dialog
                                          // Navigate to Upload
                                          if (bookingId != null) {
                                            context.go(
                                                '/upload-document/$bookingId');
                                          } else {
                                            context.go('/home');
                                          }
                                        },
                                        child: const Text('OK'),
                                      )
                                    ],
                                  ),
                                );
                              }
                            }
                          }
                        },
                  child: vm.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Buat Pemesanan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
