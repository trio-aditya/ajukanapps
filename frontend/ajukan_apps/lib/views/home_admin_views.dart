import 'package:app_rent/views/histori_views.dart';
import 'package:app_rent/views/keranjang_views.dart';
import 'package:app_rent/views/login_views.dart';
import 'package:app_rent/views/notifikasi_views.dart';
import 'package:app_rent/views/profil_views.dart';
import 'package:app_rent/views/verifikasi_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/constans.dart';
import 'package:app_rent/controllers/cart_controller.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:app_rent/views/edit_transaksi_views.dart';

void main() {
  runApp(const HomeAdminViews());
}

class HomeAdminViews extends StatefulWidget {
  const HomeAdminViews({Key? key}) : super(key: key);

  @override
  State<HomeAdminViews> createState() => _HomeAdminViewsState();
}

class _HomeAdminViewsState extends State<HomeAdminViews> {
  String baseUrl = 'https://apprent.tigao.id';
  //String baseUrl = 'http://localhost:8000';
  int _selectedIndex = 0;
  String userName = '';
  String userPhoto = '';
  String? token;
  List transaksiList = [];
  bool isLoading = true;

  final TextEditingController _searchController = TextEditingController();
  String query = '';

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

    await fetchTransaksi();
  }

  Future<void> fetchTransaksi() async {
    try {
      if (token == null) {
        print('Token not found, redirect to login.');
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginViews()),
          );
        }
        return;
      }

      final response = await http.get(
        Uri.parse('$baseUrl/api/verifikasi_transaksi'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print('Response transaksi: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          transaksiList = data['data'] ?? [];
          isLoading = false;
        });
      } else {
        print('Gagal memuat data. Status: ${response.statusCode}');
        setState(() => isLoading = false);
      }
    } catch (e) {
      print('Error fetchTransaksi: $e');
      setState(() => isLoading = false);
    }
  }

  /// Format rupiah
  String formatRupiah(dynamic number) {
    double value;

    if (number is String) {
      // hilangkan koma, lalu ubah ke double
      value = double.tryParse(number) ?? 0.0;
    } else if (number is int) {
      value = number.toDouble();
    } else if (number is double) {
      value = number;
    } else {
      value = 0.0;
    }

    final formatCurrency = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return formatCurrency.format(value);
  }

  /// Fungsi logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginViews()),
        (route) => false,
      );
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      Scaffold(
        backgroundColor: const Color(0xffE5E5E5),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //Start Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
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

                          const SizedBox(width: 10),
                          Text(
                            'Hai, ',
                            style: primaryTextStyle.copyWith(
                              fontSize: 14,
                              fontWeight: bold,
                            ),
                          ),
                          Text(
                            userName,
                            style: primaryTextStyle.copyWith(
                              fontSize: 14,
                              fontWeight: bold,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: logout,
                            icon: const Icon(
                              Icons.notifications_none,
                              color: Colors.redAccent,
                              size: 22,
                            ),
                            tooltip: 'Notifikasi',
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                          // const SizedBox(width: 2),
                          IconButton(
                            onPressed: logout,
                            icon: const Icon(
                              Icons.logout,
                              color: Colors.grey,
                              size: 22,
                            ),
                            tooltip: 'Keluar',
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // End Header
                  const SizedBox(height: 20),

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

                  const SizedBox(height: 20),

                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Pencarian...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() => query = value);
                    },
                  ),

                  const SizedBox(height: 16),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Menu Utama",
                      style: darkTextStyle.copyWith(
                        fontSize: 16,
                        fontWeight: bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Statistik Dashboard — kotak kanan sejajar di sisi kanan
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isSmall = constraints.maxWidth < 420;
                      // tentukan lebar kotak kanan (maks 160 atau 28% dari lebar)
                      final rightBoxWidth = isSmall
                          ? (constraints.maxWidth / 2) - 12
                          : (constraints.maxWidth * 0.25).clamp(100.0, 160.0);

                      if (isSmall) {
                        // Mode kecil: tampil vertikal (tetap rapi)
                        return Column(
                          children: [
                            Container(
                              height: 130,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB3E5FC),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFF40C4FF),
                                  width: 2,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.account_balance_wallet_outlined,
                                    size: 36,
                                    color: Colors.black87,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Rp2.350.000',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Nominal Transaksi',
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 70,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFC7B7FF),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: const [
                                        Text(
                                          '1',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          'Semua Transaksi',
                                          style: TextStyle(fontSize: 13),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Container(
                                    height: 70,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFD8B3),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: const [
                                        Text(
                                          '9',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          'Jumlah Alat',
                                          style: TextStyle(fontSize: 13),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      }

                      // Mode lebar: baris dengan kotak kanan menempel ke sisi kanan
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // kiri: kotak besar mengambil sisa ruang
                          Expanded(
                            child: Container(
                              height: 130,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB3E5FC),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFF40C4FF),
                                  width: 2,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.account_balance_wallet_outlined,
                                    size: 36,
                                    color: Colors.black87,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Rp2.350.000',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Nominal Transaksi',
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          // kanan: Column yang di-align ke kanan, dengan lebar tetap
                          Align(
                            alignment: Alignment.centerRight,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment:
                                  CrossAxisAlignment.end, // pastikan kanan
                              children: [
                                // Kotak atas (Semua Transaksi)
                                Container(
                                  width: rightBoxWidth,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFC7B7FF),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Text(
                                        '1',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Semua Transaksi',
                                        style: TextStyle(fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                                // Kotak bawah (Jumlah Alat)
                                Container(
                                  width: rightBoxWidth,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFD8B3),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Text(
                                        '9',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Jumlah Alat',
                                        style: TextStyle(fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Transaksi Pengajuan Sewa",
                      style: darkTextStyle.copyWith(
                        fontSize: 16,
                        fontWeight: bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  if (isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (transaksiList.isEmpty)
                    const Center(child: Text("Tidak ada data transaksi"))
                  else
                    for (var transaksi in transaksiList)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Image.network(
                              "$baseUrl/storage/${transaksi['user']['foto'] ?? ''}",
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                print("Gagal memuat gambar: $error");
                                return const Icon(
                                  Icons.account_circle,
                                  size: 60,
                                  color: Colors.grey,
                                );
                              },
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    transaksi['user']['name'] ?? '',
                                    style: secondaryTextStyle.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Total : ${formatRupiah(transaksi['total_transaksi'])}",
                                    style: secondaryTextStyle.copyWith(
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Status : ${transaksi['status_transaksi']['status_transaksi']}",
                                    style: secondaryTextStyle.copyWith(
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                // Menambil id ketika di klik
                                final idTransaksi = transaksi['id_transaksi'];

                                // Navigasi ke halaman edit dan kirim idTransaksi
                                // Get.to(
                                //   () => EditTransaksiViews(
                                //     idTransaksi: idTransaksi,
                                //   ),
                                // );
                                Get.to(
                                  () => VerifikasiViews(transaksi: transaksi),
                                );
                              },
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                ],
              ),
            ),
          ),
        ),
      ),

      // Halaman lainnya
      const HistoriViews(),
      KeranjangViews(),
      const NotifikasiViews(),
      const ProfilViews(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_outlined),
            label: 'Histori',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
