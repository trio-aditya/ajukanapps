import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class WilayahService {
  final String baseUrl = "https://apprent.tigao.id/api";

  Future<List<dynamic>> fetchKecamatan() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final response = await http.get(
      Uri.parse("$baseUrl/kecamatan"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data; // langsung return list kecamatan
    } else {
      throw Exception("Gagal memuat data wilayah");
    }
  }
}
