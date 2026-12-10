import 'package:fieldtrack/views/kontak_kami_views.dart';
import 'package:fieldtrack/views/login_views.dart';
import 'package:fieldtrack/views/notifikasi_views.dart';
import 'package:fieldtrack/views/profil_saya_views.dart';
import 'package:fieldtrack/views/tentang_aplikasi_views.dart';
import 'package:flutter/material.dart';
import 'package:fieldtrack/views/home_views.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilViews extends StatefulWidget {
  const ProfilViews({super.key});

  @override
  State<ProfilViews> createState() => _ProfilViewsState();
}

class _ProfilViewsState extends State<ProfilViews> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  String? token;
  String userName = '';
  String userPhoto = '';
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      token = prefs.getString('token');
      userName = prefs.getString('name') ?? 'Pengguna';
      userPhoto = prefs.getString('foto') ?? '';
      userEmail = prefs.getString('email') ?? '';
    });
  }

  //Fungsi logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // hapus token atau data login

    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginViews()),
      );
    }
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
          "Profil",
          style: TextStyle(
            color: Color(0xFF1E1E24),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Profile Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          backgroundColor: Color(0xFFF1F1F1),
                          child: Icon(
                            Icons.person,
                            size: 35,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${userName}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),

                              SizedBox(height: 4),

                              Text(
                                '${userEmail}',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),
                    const Divider(),

                    _menuItem(
                      icon: Icons.person_outline,
                      title: "Profil Saya",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfilSayaViews(),
                          ),
                        );
                      },
                    ),

                    _menuItem(
                      icon: Icons.security,
                      title: "Akun & Keamanan",
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Menu Bantuan
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _menuItem(
                      icon: Icons.support_agent,
                      title: "Kontak Kami",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const KontakKamiViews(),
                          ),
                        );
                      },
                    ),

                    _menuItem(
                      icon: Icons.info_outline,
                      title: "Tentang Aplikasi",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TentangAplikasiViews(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Logout
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: _menuItem(
                  icon: Icons.logout,
                  title: "Keluar",
                  iconColor: Colors.red,
                  textColor: Colors.red,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("Konfirmasi Logout"),
                          content: const Text(
                            "Apakah Anda yakin ingin keluar dari aplikasi?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context); // Menutup dialog
                              },
                              child: const Text("Batal"),
                            ),
                            TextButton(
                              onPressed: () async {
                                Navigator.pop(context); // menutup dialog
                                await logout(); // Fungsi logout
                              },
                              child: const Text("Logout"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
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
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const NotifikasiViews()),
              );
              break;

            case 3:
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
              color: Colors.grey,
            ),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/profil.png',
              width: 26,
              height: 26,
              color: Colors.orange,
            ),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

Widget _menuItem({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
  Color iconColor = Colors.black87,
  Color textColor = Colors.black87,
}) {
  return ListTile(
    leading: Icon(icon, color: iconColor, size: 22),
    title: Text(
      title,
      style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
    ),
    trailing: const Icon(Icons.chevron_right, color: Colors.grey),
    onTap: onTap,
  );
}
