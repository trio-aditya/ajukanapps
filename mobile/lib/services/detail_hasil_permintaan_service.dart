import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:fieldtrack/models/detail_hasil_permintaan_model.dart';

class DetailHasilPermintaanService {
  final String baseUrl = 'https://kapmreports.tigao.id/api/permintaan';
  final String token;

  DetailHasilPermintaanService(this.token);

  Map<String, String> get headers => {
    // 'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };

  Future<List<DetailHasilPermintaanModel>> getRoles(
    int idHasilPermintaan,
  ) async {
    final response = await http.get(
      Uri.parse('$baseUrl/$idHasilPermintaan'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List roles = data['data'];
      return roles.map((e) => DetailHasilPermintaanModel.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat detail hasil permintaan');
    }
  }
}
