import 'package:app_rent/views/home_views.dart';
import 'package:app_rent/views/login_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/constans.dart';

void main() {
  runApp(const StatusPembayaranViews());
}

class StatusPembayaranViews extends StatelessWidget {
  const StatusPembayaranViews({super.key});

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
                "Terimakasih",
                style: secondaryTextStyle.copyWith(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 1),
              Text(
                "Pembayaran berhasil",
                style: secondaryTextStyle.copyWith(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              Text(
                "Alat akan segera dikirim ke",
                style: secondaryTextStyle.copyWith(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 1),
              Text(
                "alamat Anda",
                style: secondaryTextStyle.copyWith(fontSize: 20),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Center(
                child: Image.asset(
                  'assets/image/alat_berat.png',
                  height: 301,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 45),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeViews(),
                      ),
                    );
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   const SnackBar(
                    //     content: Text("Pembayaran sedang diproses..."),
                    // );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryButtonColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "KEMBALI KE HALAMAN BERANDA",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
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
