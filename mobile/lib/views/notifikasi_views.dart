import 'package:fieldtrack/views/profil_views.dart';
import 'package:flutter/material.dart';
import 'package:fieldtrack/views/home_views.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotifikasiViews extends StatefulWidget {
  const NotifikasiViews({super.key});

  @override
  State<NotifikasiViews> createState() => _NotifikasiViewsState();
}

class _NotifikasiViewsState extends State<NotifikasiViews> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  String? token;

  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      token = prefs.getString('token');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Notifikasi",
          style: TextStyle(
            color: Color(0xFF1E1E24),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/image/icon/notifications.png',
                width: 180,
                height: 180,
              ),

              const SizedBox(height: 32),

              const Text(
                "Tidak ada notifikasi",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E1E24),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Anda tidak memiliki notifikasi saat ini,\nterima kasih",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.5),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomeViews()),
              );
              break;

            case 1:
              break;

            case 2:
              break;

            case 3:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProfilViews()),
              );
              break;
          }
        },

        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/home.png',
              width: 26,
              height: 26,
              color: Colors.grey,
            ),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/dashboard.png',
              width: 26,
              height: 26,
              color: Colors.grey,
            ),
            label: 'Laporan',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/notification2.png',
              width: 26,
              height: 26,
              color: Colors.orange,
            ),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/profil.png',
              width: 26,
              height: 26,
              color: Colors.grey,
            ),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
