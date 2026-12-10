import 'dart:convert';
import 'package:http/http.dart' as http;

class ProfileService {
  final String token;

  ProfileService(this.token);

  Future<void> updateProfile(
    String name,
    String username,
    String email,
    String phone,
  ) async {
    final response = await http.put(
      Uri.parse('https://kapmreports.tigao.id/api/profile'),
      // Uri.parse('http://127.0.0.1:8000/api/profile'),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
      body: {
        'name': name,
        'username': username,
        'email': email,
        'nomor_telepon': phone,
      },
    );

    print(response.body);

    if (response.statusCode != 200) {
      throw Exception('Gagal update profil');
    }
  }

  //Ubah Password
  Future<void> updatePassword(
    passwordLama,
    String password,
    String konfirmasiPassword,
  ) async {
    final response = await http.put(
      Uri.parse('https://kapmreports.tigao.id/api/update_password'),
      // Uri.parse('http://127.0.0.1:8000/api/profile'),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
      body: {
        'password_lama': passwordLama,
        'password': password,
        'password_confirmation': konfirmasiPassword,
      },
    );

    print(response.body);

    if (response.statusCode != 200) {
      throw Exception('Gagal update profil');
    }
  }
}
