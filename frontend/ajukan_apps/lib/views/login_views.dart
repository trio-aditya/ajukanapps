import 'package:app_rent/views/home_views.dart';
import 'package:app_rent/views/home_admin_views.dart';
import 'package:app_rent/views/home_alkal_views.dart';
import 'package:app_rent/views/home_penyewa_views.dart';
import 'package:app_rent/views/register_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/constans.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginViews extends StatefulWidget {
  const LoginViews({super.key});

  @override
  State<LoginViews> createState() => _LoginViewsState();
}

class _LoginViewsState extends State<LoginViews> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  String? role;

  Future<void> _login() async {
    // Validasi input
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email and password cannot be empty')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      //final url = Uri.parse('http://localhost:8000/api/login');
      final url = Uri.parse('https://apprent.tigao.id/api/login');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': _emailController.text.trim(),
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
        prefs.setString('token', data['token']);
        prefs.setInt('id', data['user']['id']);
        prefs.setString('name', data['user']['name']);
        prefs.setString('photo', data['user']['photo'] ?? '');
        prefs.setInt('role_id', data['user']['role_id'] ?? '');

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Login successful!')));

        //jika super admin dan admin
        if (data['user']['role_id'] == 1 || data['user']['role_id'] == 2) {
          // Arahkan ke HomeViews
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeAdminViews()),
            // MaterialPageRoute(builder: (context) => const HomeViews()),
          );
          //jika Admin Alkal
        } else if (data['user']['role_id'] == 3) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeAlkalViews()),
          );
          //Jika Penyewa
        } else if (data['user']['role_id'] == 4) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomePenyewaViews()),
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
              Text(
                "Selamat Datang",
                style: textTextStyle.copyWith(fontSize: 30, fontWeight: bold),
              ),
              SizedBox(height: 11),
              Text(
                "Temukan Alat Berat sesuai kebutuhan Anda",
                style: secondaryTextStyle.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 104),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Email",
                    style: textTextStyle.copyWith(
                      fontSize: 12,
                      fontWeight: bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      hintText: 'Enter your email',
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
                      hintText: 'Enter your password',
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
                          color: buttonColor,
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
                          backgroundColor: primaryButtonColor,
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegisterViews(),
                        ),
                      );
                    },
                    child: Text(
                      "   Register",
                      style: secondaryTextStyle.copyWith(fontSize: 12),
                    ),
                  ),
                  // Text(
                  //   "Register",
                  //   style: secondaryTextStyle.copyWith(fontSize: 12),
                  // ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
