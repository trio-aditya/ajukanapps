import 'package:app_rent/views/histori_views_old.dart';
import 'package:app_rent/views/keranjang_views.dart';
import 'package:app_rent/views/login_views.dart';
import 'package:app_rent/views/notifikasi_views.dart';
import 'package:app_rent/views/profil_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/constans.dart';

void main() {
  runApp(const HomeViews());
}

class HomeViews extends StatefulWidget {
  const HomeViews({Key? key}) : super(key: key);

  @override
  State<HomeViews> createState() => _HomeViewsState();
}

class _HomeViewsState extends State<HomeViews> {
  int _selectedIndex = 0;

  // daftar halaman
  final List<Widget> _pages = [
    const BerandaViews(),
    const HistoriViews(),
    const KeranjangViews(),
    const NotifikasiViews(),
    const ProfilViews(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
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
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_outlined),
            activeIcon: Icon(Icons.history),
            label: 'Histori',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// Start Halaman Beranda
class BerandaViews extends StatelessWidget {
  const BerandaViews({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {'name': 'Dum Truk 3 ton', 'price': 250000, 'images': 'DumTruk.png'},
      {
        'name': 'Mesin Gilas 1 sampai 8 ton',
        'price': 500000,
        'images': 'MesinGilas.png',
      },
      {
        'name': 'Mesin Gilas 6 sampai 10 ton',
        'price': 500000,
        'images': 'MesinGilas.png',
      },
      {'name': 'Hand Stemper', 'price': 50000, 'images': 'HandStempler.png'},
      {
        'name': 'Vibator Rolier (Vibro)',
        'price': 150000,
        'images': 'VibatorRoller.png',
      },
      {'name': 'Motor Grader', 'price': 150000, 'images': 'MotorGrader.png'},
    ];

    return Scaffold(
      backgroundColor: Color(0xffE5E5E5),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [Image.asset('assets/image/user.png', width: 50)],
                ),

                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Halo,",
                    style: primaryTextStyle.copyWith(
                      fontSize: 22,
                      fontWeight: bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),

                const SizedBox(height: 5),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Lorem Ipsum",
                    style: primaryTextStyle.copyWith(
                      fontSize: 22,
                      fontWeight: bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),

                const SizedBox(height: 8),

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

                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Daftar Alat",
                    style: darkTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),

                const SizedBox(height: 10),

                for (int i = 1; i <= 10; i++)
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
                        Image.asset(
                          'assets/image/alat/DumTruk.png',
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Dum Truk 3 ton",
                                style: secondaryTextStyle.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Rp250.000 / Hari",
                                style: secondaryTextStyle.copyWith(
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Ditambahkan ke keranjang!"),
                                duration: Duration(seconds: 1),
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
    );
  }
}
