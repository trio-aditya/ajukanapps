import 'package:app_rent/views/histori_views.dart';
import 'package:app_rent/views/keranjang_views.dart';
import 'package:app_rent/views/login_views.dart';
import 'package:app_rent/views/notifikasi_views.dart';
import 'package:app_rent/views/profil_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/constans.dart';
import 'package:app_rent/controllers/cart_controller.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

void main() {
  runApp(const HomePenyewaViews());
}

class HomePenyewaViews extends StatefulWidget {
  const HomePenyewaViews({Key? key}) : super(key: key);

  @override
  State<HomePenyewaViews> createState() => _HomePenyewaViewsState();
}

class _HomePenyewaViewsState extends State<HomePenyewaViews> {
  String baseUrl = 'https://apprent.tigao.id';
  //String baseUrl = 'http://localhost:8000';
  int _selectedIndex = 0;
  String userName = '';
  String userPhoto = '';
  String? token;
  List<dynamic> alatBerat = [];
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

    await fetchAlatBerat();
  }

  Future<void> fetchAlatBerat() async {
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
        Uri.parse('$baseUrl/api/alat_berat'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print('Response alat_berat: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          alatBerat = data['data'] ?? [];
          isLoading = false;
        });
      } else {
        print('Gagal memuat data. Status: ${response.statusCode}');
        setState(() => isLoading = false);
      }
    } catch (e) {
      print('Error fetchAlatBerat: $e');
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
                            'Hai,',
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
                      hintText: 'Cari alat...',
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
                      "Daftar Alat",
                      style: darkTextStyle.copyWith(
                        fontSize: 16,
                        fontWeight: bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  if (isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (alatBerat.isEmpty)
                    const Center(child: Text("Tidak ada data alat berat"))
                  else
                    for (var alat in alatBerat)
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
                            // Image.network(
                            //   "$baseUrl/storage/${alat['gambar_alat']}",
                            //   fit: BoxFit.cover,
                            //   width: 60,
                            //   height: 60,
                            //   headers: const {"Connection": "keep-alive"},
                            //   errorBuilder: (context, error, stackTrace) {
                            //     print("Gagal memuat gambar: $error");
                            //     return const Icon(
                            //       Icons.broken_image,
                            //       size: 40,
                            //       color: Colors.grey,
                            //     );
                            //   },
                            // ),
                            FadeInImage(
                              placeholder: const AssetImage(
                                'assets/image/loading.png',
                              ),
                              image: NetworkImage(
                                "$baseUrl/storage/${alat['gambar_alat']}",
                              ),
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              imageErrorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.broken_image, size: 40);
                              },
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    alat['nama_alat'] ?? '',
                                    style: secondaryTextStyle.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        formatRupiah(alat['tarif'] ?? 0),
                                        style: secondaryTextStyle.copyWith(
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      const SizedBox(width: 4), // jarak kecil
                                      Text(
                                        '/${alat['satuan_waktu']?['nama_satuan_waktu'] ?? '-'}',
                                        style: secondaryTextStyle.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                // CartController.addToCart(alat);
                                // CartController.instance.addToCart(alat);
                                final cartController =
                                    Get.find<CartController>();
                                cartController.addToCart(alat);

                                // final cart = Get.find<CartController>();
                                // cart.addToCart(alat);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "${alat['nama_alat']} ditambahkan ke keranjang!",
                                    ),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.add_shopping_cart,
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
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Keranjang',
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
