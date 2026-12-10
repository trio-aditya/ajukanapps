import 'package:fieldtrack/models/hasil_permintaan_model.dart';
import 'package:fieldtrack/services/hasil_permintaan_service.dart';
import 'package:fieldtrack/views/notifikasi_views.dart';
import 'package:fieldtrack/views/profil_views.dart';
import 'package:flutter/material.dart';
import 'package:fieldtrack/views/login_views.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeViews extends StatefulWidget {
  const HomeViews({super.key});

  @override
  State<HomeViews> createState() => _HomeViewsState();
}

class _HomeViewsState extends State<HomeViews> {
  List<HasilPermintaanModel> listPermintaan = [];

  String baseUrl = 'https://ajukanapps.tigao.id';
  String? token;
  String userName = '';
  String userPhoto = '';

  //Dashboard
  int totalSemua = 0;
  int totalApproval = 0;
  int totalRevisi = 0;
  int totalReject = 0;
  int totalPending = 0;

  int _currentIndex = 0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    initData();
    // _loadToken();
  }

  Future<void> initData() async {
    setState(() {
      isLoading = true;
    });

    try {
      await _loadToken();
      await loadDashboard();
      await loadHasilPermintaan();
    } catch (e) {
      print(e);
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      token = prefs.getString('token');
      userName = prefs.getString('name') ?? 'Pengguna';
      userPhoto = prefs.getString('foto') ?? '';
    });
  }

  // Fungsi logout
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

  //Fungsi refresh data
  Future<void> refreshData() async {
    await loadDashboard();
    await loadHasilPermintaan();
  }

  //Dashboard
  Future<void> loadDashboard() async {
    try {
      if (token == null || token!.isEmpty) {
        return;
      }
    } catch (e) {
      print("Error Dashboard: $e");
    }
  }

  Future<void> loadHasilPermintaan() async {
    try {
      final service = HasilPermintaanService(token!);

      final data = await service.getRoles();

      setState(() {
        listPermintaan = data;
      });
    } catch (e) {
      print('Error Hasil Permintaan: $e');
    }
  }

  // Helper Widget untuk kotak statistik kecil di sisi kanan
  Widget _buildStatItem({
    required String value,
    required String label,
    required Color boxColor,
  }) {
    return Column(
      children: [
        Container(
          height: 60,
          width: double.infinity,
          decoration: BoxDecoration(
            color: boxColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  void _onBottomNavTap(int index) {
    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        break;

      case 1:
        if (token != null) {
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Token tidak ditemukan, silakan login ulang'),
            ),
          );
        }

        break;

      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const NotifikasiViews()),
        );
        break;

      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ProfilViews()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onBottomNavTap,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/home.png',
              width: 26,
              height: 26,
              color: _currentIndex == 0 ? Colors.orange : Colors.grey,
            ),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/dashboard.png',
              width: 26,
              height: 26,
              color: _currentIndex == 1 ? Colors.orange : Colors.grey,
            ),
            label: 'Permintaan',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/notification2.png',
              width: 26,
              height: 26,
              color: _currentIndex == 2 ? Colors.orange : Colors.grey,
            ),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icon/profil.png',
              width: 26,
              height: 26,
              color: _currentIndex == 3 ? Colors.orange : Colors.grey,
            ),
            label: 'Profil',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: RefreshIndicator(
                  color: Colors.orange,
                  onRefresh: refreshData,
                  child: ListView(
                    children: [
                      const SizedBox(height: 10),

                      /// --- Header ---
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset('assets/image/logo.png', width: 100),
                              const SizedBox(width: 10),
                            ],
                          ),
                          GestureDetector(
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
                                          Navigator.pop(
                                            context,
                                          ); // Menutup dialog
                                        },
                                        child: const Text("Batal"),
                                      ),
                                      TextButton(
                                        onPressed: () async {
                                          Navigator.pop(
                                            context,
                                          ); // menutup dialog
                                          await logout(); // Fungsi logout
                                        },
                                        child: const Text("Logout"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: Image.asset(
                              'assets/image/icon/logout.png',
                              width: 26,
                              height: 26,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      /// --- Greeting ---
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundImage:
                                (userPhoto != null && userPhoto.isNotEmpty)
                                ? NetworkImage("$baseUrl/storage/$userPhoto")
                                : null,
                            child: (userPhoto == null || userPhoto.isEmpty)
                                ? const Icon(Icons.person)
                                : null,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Hai, $userName',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          Image.asset(
                            'assets/image/icon/notification.png',
                            width: 26,
                            height: 26,
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      /// --- Pencarian ---
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F6F6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/image/icon/search.png',
                              width: 26,
                              height: 26,
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Pencarian',
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            Image.asset(
                              'assets/image/icon/mic.png',
                              width: 26,
                              height: 26,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// --- Banner ---
                      Container(
                        height: 140,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF8C00), Color(0xFFFF6A00)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Row(
                          children: [
                            Center(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  'assets/image/banner.png',
                                  height: 180,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Data Permintaan',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              if (token != null) {
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Token tidak ditemukan, silakan login ulang',
                                    ),
                                  ),
                                );
                              }
                            },
                            child: const Text(
                              'Lihat Semua',
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),

                      // Contoh implementasi List UI sederhana di bawah header (bisa disesuaikan komponennya)
                      // ...listPemeriksaan.asMap().entries.map((entry) { //menampilkan semua data
                      ...listPermintaan.take(3).toList().asMap().entries.map((
                        entry,
                      ) {
                        return _buildTaskItem(
                          item: entry.value,
                          index: entry.key,
                        );
                      }).toList(),

                      const SizedBox(height: 5),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  // Helper Widget opsional untuk menyusun List Tugas di bawah dashboard statistik
  Widget _buildTaskItem({
    required HasilPermintaanModel item,
    required int index,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.orange.withOpacity(0.2),
            child: Text(
              '${index + 1}',
              style: const TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.judulPermintaan,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  item.deskripsiPermintaan,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),

                const SizedBox(height: 2),

                Text(
                  item.prioritasPermintaan,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),

                const SizedBox(height: 2),

                Text(
                  '${item.tanggalPermintaan}',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          IconButton(
            icon: const Icon(Icons.visibility_outlined, color: Colors.blue),
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (_) => DetailHasilPermintaanViews(
              //       controller: DetailHasilPermintaanController(token: token!),
              //       token: token!,
              //       idPermintaan: item.idPermintaan,
              //     ),
              //   ),
              // ).then((_) {
              //   refreshData();
              // });
            },
          ),
        ],
      ),
    );
  }
}
