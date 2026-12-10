class HasilPermintaanModel {
  final int idPermintaan;
  final int pemohonId;
  final int statusId;
  final int developerId;

  final String nomorPermintaan;
  final String judulPermintaan;
  final String tanggalPermintaan;
  final String jenisPermintaan;
  final String deskripsiPermintaan;
  final String prioritasPermintaan;

  HasilPermintaanModel({
    required this.idPermintaan,
    required this.pemohonId,
    required this.statusId,
    required this.developerId,
    required this.nomorPermintaan,
    required this.judulPermintaan,
    required this.tanggalPermintaan,
    required this.jenisPermintaan,
    required this.deskripsiPermintaan,
    required this.prioritasPermintaan,
  });

  factory HasilPermintaanModel.fromJson(Map<String, dynamic> json) {
    return HasilPermintaanModel(
      idPermintaan: int.tryParse(json['id_permintaan']?.toString() ?? '0') ?? 0,
      pemohonId: int.tryParse(json['pemohon_id']?.toString() ?? '0') ?? 0,
      statusId: int.tryParse(json['status_id']?.toString() ?? '0') ?? 0,
      developerId: int.tryParse(json['developer_id']?.toString() ?? '0') ?? 0,
      nomorPermintaan: json['nomor']?.toString() ?? '',
      judulPermintaan: json['judul']?.toString() ?? '',
      tanggalPermintaan: json['target_tanggal']?.toString() ?? '',
      jenisPermintaan: json['jenis']?.toString() ?? '',
      deskripsiPermintaan: json['deskripsi']?.toString() ?? '',
      prioritasPermintaan: json['prioritas']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_permintaan': idPermintaan,
      'pemohon_id': pemohonId,
      'status_id': statusId,
      'developer_id': developerId,
      'nomor': nomorPermintaan,
      'judul': judulPermintaan,
      'target_tanggal': tanggalPermintaan,
      'jenis': jenisPermintaan,
      'deskripsi': deskripsiPermintaan,
      'prioritas': prioritasPermintaan,
    };
  }
}
