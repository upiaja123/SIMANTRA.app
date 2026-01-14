class Pemesanan {
  final String id;
  final String userId;
  final String lahanId;
  final String jenazahId;
  final DateTime tanggalPesan;
  final String status;
  final double totalBayar;

  // Relations (Fetched via join usually, or separate fetch)
  // For simplicity, we might just store basic info or dynamic map
  final Map<String, dynamic>? lahan;
  final Map<String, dynamic>? jenazah;
  final Map<String, dynamic>? user;

  Pemesanan({
    required this.id,
    required this.userId,
    required this.lahanId,
    required this.jenazahId,
    required this.tanggalPesan,
    required this.status,
    required this.totalBayar,
    this.lahan,
    this.jenazah,
    this.user,
  });

  factory Pemesanan.fromJson(Map<String, dynamic> json) {
    return Pemesanan(
      id: json['id'],
      userId: json['user_id'],
      lahanId: json['lahan_id'],
      jenazahId: json['jenazah_id'],
      tanggalPesan: DateTime.parse(json['tanggal_pesan']),
      status: json['status'],
      totalBayar: (json['total_bayar'] as num).toDouble(),
      lahan: json['lahan_makam'],
      jenazah: json['jenazah'],
      user: json['profiles'], // Assuming join on profiles
    );
  }
}
