import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_app/core/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

class UploadDocumentScreen extends StatefulWidget {
  final String bookingId;
  const UploadDocumentScreen({super.key, required this.bookingId});

  @override
  State<UploadDocumentScreen> createState() => _UploadDocumentScreenState();
}

class _UploadDocumentScreenState extends State<UploadDocumentScreen> {
  PlatformFile? _pickedFile;
  bool _isUploading = false;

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
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
    );
    if (result != null) {
      setState(() {
        _pickedFile = result.files.first;
      });
    }
  }

  Future<void> _upload() async {
    if (_pickedFile == null) return;

    setState(() => _isUploading = true);

    try {
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${_pickedFile!.name}';
      final path = 'dokumen_kematian/$fileName';

      // 1. Upload to Supabase Storage
      // Assuming bucket 'dokumen' exists. If not, this will fail.
      // For mobile (File object), use upload(). For web (bytes), use uploadBinary().
      // file_picker on mobile returns path, on web returns bytes.

      String? publicUrl;
      final storage = Supabase.instance.client.storage.from('dokumen');

      if (_pickedFile!.path != null) {
        // Mobile/Desktop
        final file = File(_pickedFile!.path!);
        await storage.upload(path, file);
      } else if (_pickedFile!.bytes != null) {
        // Web
        await storage.uploadBinary(path, _pickedFile!.bytes!);
      } else {
        throw 'File invalid';
      }

      publicUrl = storage.getPublicUrl(path);

      // 2. Insert into dokumen_kematian table
      final bookingId = widget.bookingId;
      await Supabase.instance.client.from('dokumen_kematian').insert({
        'pemesanan_id': bookingId,
        'file_url': publicUrl,
        'tipe_dokumen': 'surat_kematian', // default for now
        'status_validasi': 'menunggu',
      });

      // 3. Update Status Pemesanan
      await Supabase.instance.client
          .from('pemesanan')
          .update({'status': 'menunggu_validasi'}).eq('id', bookingId);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Dokumen berhasil diupload')));
        context.go('/home'); // Back to home
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Upload gagal: $e')));
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Upload Dokumen'),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              'Silakan upload Surat Keterangan Kematian atau KTP Jenazah.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            InkWell(
              onTap: _pickFile,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[100],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.upload_file, size: 50, color: Colors.grey[600]),
                    const SizedBox(height: 12),
                    Text(_pickedFile != null
                        ? _pickedFile!.name
                        : 'Pilih File (PDF/JPG/PNG)'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isUploading || _pickedFile == null ? null : _upload,
                child: _isUploading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Upload & Kirim'),
              ),
            ),
            if (_pickedFile != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: TextButton(
                  onPressed: () => setState(() => _pickedFile = null),
                  child: const Text('Hapus file',
                      style: TextStyle(color: Colors.red)),
                ),
              )
          ],
        ),
      ),
    );
  }
}
