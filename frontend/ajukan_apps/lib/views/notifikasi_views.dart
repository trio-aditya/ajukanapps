import 'package:app_rent/views/home_views.dart';
import 'package:app_rent/views/login_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/constans.dart';

void main() {
  runApp(const NotifikasiViews());
}

class NotifikasiViews extends StatelessWidget {
  const NotifikasiViews({super.key});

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
              const SizedBox(height: 110),
              Text(
                "Tidak ada notifikasi",
                style: secondaryTextStyle.copyWith(fontSize: 16),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12),
              Text(
                "Anda tidak memiliki notifikasi saat ini",
                style: secondaryTextStyle.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 1),
              Text(
                "Terimakasih",
                style: secondaryTextStyle.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Center(
                child: Image.asset(
                  'assets/image/notification.png',
                  height: 301,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 45),
            ],
          ),
        ),
      ),
    );
  }
}
