import 'package:fieldtrack/views/home_views.dart';
import 'package:fieldtrack/views/register_views.dart';
import 'package:flutter/material.dart';
import 'package:fieldtrack/constans.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fieldtrack/session_timeout.dart';

class LoginViews extends StatefulWidget {
  const LoginViews({super.key});

  @override
  State<LoginViews> createState() => _LoginViewsState();
}

class _LoginViewsState extends State<LoginViews> {
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  Future<void> _login() async {
    // Validasi input
    if (_loginController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email/username and password cannot be empty'),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final url = Uri.parse('https://ajukanapps.tigao.id/api/login');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'login': _loginController.text.trim(),
          'password': _passwordController.text.trim(),
        }),
      );
      print('Response login: ${response.body}');

      final data = jsonDecode(response.body);
      setState(() => _isLoading = false);

      // Cek apakah status true dan ada token
      if (response.statusCode == 200 &&
          data['status'] == true &&
          data['token'] != null) {
        // Simpan token ke SharedPreferences
        final data = json.decode(response.body);

        final prefs = await SharedPreferences.getInstance();
        final user = data['user'];
        final roleId = int.tryParse(user['role_id']?.toString() ?? '0') ?? 0;
        await prefs.setString('token', data['token']?.toString() ?? '');
        await prefs.setInt(
          'id',
          int.tryParse(user['id']?.toString() ?? '0') ?? 0,
        );
        await prefs.setString('name', user['name']?.toString() ?? '');
        await prefs.setString('email', user['email']?.toString() ?? '');
        await prefs.setString('username', user['username']?.toString() ?? '');
        await prefs.setString('foto', user['foto']?.toString() ?? '');
        await prefs.setString(
          'nomor_telepon',
          user['nomor_telepon']?.toString() ?? '',
        );

        await prefs.setInt('role_id', roleId);

        // Mulai session timeout
        await SessionTimeout.start();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Login successful!')));

        //jika super admin dan admin
        if (data['user']['role_id'] == 2) {
          // Arahkan ke HomeViews
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeViews()),
            // MaterialPageRoute(builder: (context) => const HomeSurveyorViews()),
          );
          //jika developer
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Role pengguna tidak dikenali'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        // Login gagal
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? 'Invalid email or password'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE5E5E5),
      body: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  'assets/image/logo-ajukan.png',
                  height: 40,
                  // width: 200,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 50),
              Text(
                "Selamat Datang",
                style: textTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Silahkan masukkan email dan password untuk memulai menggunakan Ajukan Apps",
                textAlign: TextAlign.center,
                style: textTextStyle.copyWith(
                  fontSize: 12,
                  // fontWeight: bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 50),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Email atau Username",
                    style: textTextStyle.copyWith(
                      fontSize: 12,
                      fontWeight: bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: _loginController,
                    decoration: InputDecoration(
                      hintText: 'Masukkan email/username...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Password",
                    style: textTextStyle.copyWith(
                      fontSize: 12,
                      fontWeight: bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  TextField(
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    decoration: InputDecoration(
                      hintText: 'Masukkan password...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: primaryButtonColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      SizedBox(width: 15),
                      Text(
                        "Ingatkan saya",
                        style: greyTextStyle.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  Text(
                    "Lupa password ?",
                    style: textTextStyle.copyWith(fontSize: 12),
                  ),
                ],
              ),
              SizedBox(height: 32),

              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: warningButtonColor,
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          "LOGIN",
                          style: whiteTextStyle.copyWith(fontWeight: bold),
                        ),
                      ),
                    ),

              SizedBox(height: 11),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Anda belum memiliki akun?",
                    style: secondaryTextStyle.copyWith(fontSize: 12),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Arahkan ke halaman Register
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegisterViews(),
                        ),
                      );
                    },
                    child: Text(
                      "   Register",
                      style: warningTextStyle.copyWith(fontSize: 12),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 11),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "v.1.0.0",
                    style: secondaryTextStyle.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
