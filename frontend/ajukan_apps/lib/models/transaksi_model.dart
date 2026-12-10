class Transaksi {
  final int idTransaksi;
  final String status;
  final String totalTransaksi;
  final List<DetailTransaksi> detail;

  Transaksi({
    required this.idTransaksi,
    required this.status,
    required this.totalTransaksi,
    required this.detail,
  });

  factory Transaksi.fromJson(Map<String, dynamic> json) {
    return Transaksi(
      idTransaksi: json['id_transaksi'] ?? 0,
      status: json['status'] ?? '-',
      totalTransaksi: json['total_transaksi']?.toString() ?? '0',
      detail:
          (json['detail'] as List<dynamic>?)
              ?.map((e) => DetailTransaksi.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class DetailTransaksi {
  final String namaAlat;
  final String gambar;

  DetailTransaksi({required this.namaAlat, required this.gambar});

  factory DetailTransaksi.fromJson(Map<String, dynamic> json) {
    return DetailTransaksi(
      namaAlat: json['nama_alat'] ?? '-',
      gambar: json['gambar'] ?? '',
    );
  }
}
