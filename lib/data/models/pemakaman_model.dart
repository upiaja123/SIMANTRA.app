class Pemakaman {
  final String id;
  final String nama;
  final String alamat;
  final String? kota;
  final double? latitude;
  final double? longitude;
  final String? imageUrl;
  final double? totalLuas;

  Pemakaman({
    required this.id,
    required this.nama,
    required this.alamat,
    this.kota,
    this.latitude,
    this.longitude,
    this.imageUrl,
    this.totalLuas,
  });

  factory Pemakaman.fromJson(Map<String, dynamic> json) {
    return Pemakaman(
      id: json['id'] as String,
      nama: json['nama'],
      alamat: json['alamat'],
      kota: json['kota'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      imageUrl: json['image_url'],
      totalLuas: json['total_luas'] != null
          ? (json['total_luas'] as num).toDouble()
          : null,
    );
  }
}

class LahanMakam {
  final String id;
  final String pemakamanId;
  final String blok;
  final String nomor;
  final String tipe;
  final double harga;
  final String status; // tersedia, dipesan, terisi

  LahanMakam({
    required this.id,
    required this.pemakamanId,
    required this.blok,
    required this.nomor,
    required this.tipe,
    required this.harga,
    required this.status,
  });

  factory LahanMakam.fromJson(Map<String, dynamic> json) {
    return LahanMakam(
      id: json['id'],
      pemakamanId: json['pemakaman_id'],
      blok: json['blok'],
      nomor: json['nomor'],
      tipe: json['tipe'],
      harga: (json['harga'] as num).toDouble(),
      status: json['status'],
    );
  }

  bool get isAvailable => status == 'tersedia';
}
