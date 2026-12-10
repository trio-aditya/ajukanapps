import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fieldtrack/views/login_views.dart';
import 'package:fieldtrack/views/home_views.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  Future<void> checkLogin() async {
    // Delay splash screen
    await Future.delayed(const Duration(seconds: 3));

    // Ambil token dari SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    String token = prefs.getString('token') ?? '';

    if (!mounted) return;

    // Jika token ada
    if (token.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeViews()),
      );
    } else {
      // Jika belum login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginViews()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xFFF7931E),
      backgroundColor: const Color.fromARGB(255, 204, 83, 2),

      // body: Center(child: Image.asset('assets/image/logo.png', width: 220)),
      body: Center(
        child: Image.asset('assets/image/logo-white.png', width: 160),
      ),
    );
  }
}
