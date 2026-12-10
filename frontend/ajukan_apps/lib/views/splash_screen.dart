import 'package:app_rent/views/login_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/constans.dart';

void main() {
  runApp(const SplashScreen());
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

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
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [Image.asset('assets/image/logo.png', width: 115)],
              ),

              const SizedBox(height: 147),

              Center(
                child: Image.asset(
                  'assets/image/splash.png',
                  height: 301,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 80),

              const Text.rich(
                TextSpan(
                  text: "Ajukan ",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  children: [
                    TextSpan(
                      text: "Aplikasi ",
                      style: TextStyle(color: Color(0xFFDA8323)),
                    ),
                    TextSpan(
                      text: "Disini!",
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 11),

              Text(
                "Aplikasi resmi Dinas Komunikasi dan Informatika untuk memudahkan pengajuan dan pengelolaan upgrade/update aplikasi di seluruh perangkat daerah di Kabupaten Lampung Utara.",
                style: secondaryTextStyle.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 45),

              Align(
                alignment: Alignment.bottomRight,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginViews()),
                    );
                  },
                  borderRadius: BorderRadius.circular(50),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1D1B55),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
