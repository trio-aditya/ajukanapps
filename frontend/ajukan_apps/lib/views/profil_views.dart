import 'package:app_rent/views/edit_profil_views.dart';
import 'package:app_rent/views/home_views.dart';
import 'package:app_rent/views/login_views.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

void main() {
  runApp(const ProfilViews());
}

class ProfilViews extends StatefulWidget {
  const ProfilViews({Key? key}) : super(key: key);

  @override
  State<ProfilViews> createState() => _ProfilViewsState();
}

class _ProfilViewsState extends State<ProfilViews> {
  //String baseUrl = 'http://localhost:8000';
  String baseUrl = 'https://apprent.tigao.id';
  int _selectedIndex = 0;
  String userName = '';
  String userPhoto = '';
  String? token;

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
    userName = prefs.getString('name') ?? 'Pengguna';
    userPhoto = prefs.getString('photo') ?? '';
    print('Token tersimpan: $token');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF130160), Color(0xFF5A3DC0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 30,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (userPhoto.isNotEmpty)
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: NetworkImage(
                              "$baseUrl/storage/$userPhoto",
                            ),
                          )
                        else
                          const Icon(
                            Icons.account_circle,
                            size: 25,
                            color: Colors.grey,
                          ),

                        const SizedBox(width: 15),
                        Text(
                          userName,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.settings, color: Colors.white),
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EditProfilViews(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.edit, size: 16),
                      label: const Text("Edit profile"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.2),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              _buildInfoCard(
                title: "Tentang saya",
                icon: Icons.person_outline,
                onTap: () {
                  // Aksi logout
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),

              _buildInfoCard(
                title: "Alamat",
                icon: Icons.location_on_outlined,
                onTap: () {
                  // Aksi logout
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),

              const SizedBox(height: 10),

              // Pesanan saya
              _buildSectionTitle("Pesanan Saya"),
              _buildOrderSection(),

              const SizedBox(height: 10),

              // Bantuan
              _buildSectionTitle("Bantuan"),
              _buildInfoCard(
                title: "Pusat Bantuan",
                icon: Icons.help_outline,
                onTap: () {
                  // Aksi logout
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
              _buildInfoCard(
                title: "Chat dengan AppRent",
                icon: Icons.chat_bubble_outline,
                onTap: () {
                  // Aksi logout
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),

              // Logout
              _buildInfoCard(
                title: "Logout",
                icon: Icons.logout,
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const LoginViews()),
                    (Route<dynamic> route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.orange),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(Icons.add_circle_outline, color: Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildOrderSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _OrderItem(icon: Icons.payment, label: "Belum Bayar"),
          _OrderItem(icon: Icons.local_shipping_outlined, label: "Dikirim"),
          _OrderItem(icon: Icons.rate_review_outlined, label: "Beri Penilaian"),
        ],
      ),
    );
  }
}

class _OrderItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _OrderItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.orange),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: Colors.black87),
        ),
      ],
    );
  }
}
