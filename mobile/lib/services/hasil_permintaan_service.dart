import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fieldtrack/models/hasil_permintaan_model.dart';

class HasilPermintaanService {
  final String baseUrl = 'https://ajukanapps.tigao.id/api/permintaan';
  final String baseUrlDashboard = 'https://ajukanapps.tigao.id/api';
  final String token;

  HasilPermintaanService(this.token);

  Map<String, String> get headers => {
    // 'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };

  Future<List<HasilPermintaanModel>> getRoles() async {
    final response = await http.get(Uri.parse(baseUrl), headers: headers);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List roles = data['data'];
      return roles.map((e) => HasilPermintaanModel.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat hasil permintaan');
    }
  }
}
