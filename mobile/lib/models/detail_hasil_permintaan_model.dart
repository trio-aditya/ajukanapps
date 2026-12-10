class DetailHasilPermintaanModel {
  final int idDetailPermintaan;
  final String judulPermintaan;
  final String nomorPermintaan;
  final String jenisPermintaan;
  final String deskripsiPermintaan;
  final String prioritasPermintaan;

  DetailHasilPermintaanModel({
    required this.idDetailPermintaan,
    required this.judulPermintaan,
    required this.nomorPermintaan,
    required this.jenisPermintaan,
    required this.deskripsiPermintaan,
    required this.prioritasPermintaan,
  });

  factory DetailHasilPermintaanModel.fromJson(Map<String, dynamic> json) {
    return DetailHasilPermintaanModel(
      idDetailPermintaan: json['id_permintaan'],
      judulPermintaan: json['judul']?.toString() ?? '',
      nomorPermintaan: json['nomor']?.toString() ?? '',
      jenisPermintaan: json['jenis']?.toString() ?? '',
      deskripsiPermintaan: json['deskripsi']?.toString() ?? '',
      prioritasPermintaan: json['prioritas']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_permintaan': idDetailPermintaan,
      'judul': judulPermintaan,
      'nomor': nomorPermintaan,
      'jenis': jenisPermintaan,
      'deskripsi': deskripsiPermintaan,
      'prioritas': prioritasPermintaan,
    };
  }
}
