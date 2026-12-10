import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaksi_model.dart';

class TransaksiService {
  Future<List<Transaksi>> fetchTransaksi() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null)
      throw Exception('Token tidak ditemukan. Harap login dulu.');

    final response = await http.get(
      Uri.parse('https://apprent.tigao.id/api/verifikasi_transaksi'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List transaksiList = data['data'];
      return transaksiList.map((e) => Transaksi.fromJson(e)).toList();
    } else if (response.statusCode == 401) {
      throw Exception('Token tidak valid atau sudah kedaluwarsa');
    } else {
      throw Exception('Gagal memuat data transaksi (${response.statusCode})');
    }
  }
}
