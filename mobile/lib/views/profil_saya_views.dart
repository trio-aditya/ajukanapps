import 'package:fieldtrack/services/profile_service.dart';
import 'package:fieldtrack/views/login_views.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilSayaViews extends StatefulWidget {
  const ProfilSayaViews({super.key});

  @override
  State<ProfilSayaViews> createState() => _ProfilSayaViewsState();
}

class _ProfilSayaViewsState extends State<ProfilSayaViews> {
  String baseUrl = "https://kapmreports.tigao.id";
  // String baseUrl = "http://10.0.2.2:8000";

  final TextEditingController namaController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  String userPhoto = "";
  String token = '';

  void _showEditProfileBottomSheet() {
    final namaEditController = TextEditingController(text: namaController.text);
    final usernameEditController = TextEditingController(
      text: usernameController.text,
    );
    final emailEditController = TextEditingController(
      text: emailController.text,
    );
    final phoneEditController = TextEditingController(
      text: phoneController.text,
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Ubah Profil",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: namaEditController,
                  decoration: InputDecoration(
                    labelText: "Nama Lengkap",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: phoneEditController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: "Nomor Handphone",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: emailEditController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: usernameEditController,
                  decoration: InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () async {
                      try {
                        final service = ProfileService(token);

                        await service.updateProfile(
                          namaEditController.text,
                          usernameEditController.text,
                          emailEditController.text,
                          phoneEditController.text,
                        );

                        namaController.text = namaEditController.text;
                        usernameController.text = usernameEditController.text;
                        phoneController.text = phoneEditController.text;
                        emailController.text = emailEditController.text;

                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setString('name', namaEditController.text);
                        await prefs.setString(
                          'username',
                          usernameEditController.text,
                        );
                        await prefs.setString(
                          'email',
                          emailEditController.text,
                        );
                        await prefs.setString(
                          'nomor_telepon',
                          phoneEditController.text,
                        );
                        if (mounted) {
                          // Navigator.pop(context);
                          // ScaffoldMessenger.of(context).showSnackBar(
                          //   const SnackBar(
                          //     content: Text('Profil berhasil diperbarui'),
                          //     backgroundColor: Colors.green,
                          //   ),
                          // );
                          // setState(() {});
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginViews(),
                            ),
                            (route) => false,
                          );
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error: $e'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    child: const Text(
                      "SIMPAN PERUBAHAN",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    // print('nomor_telepon = ${prefs.getString('nomor_telepon')}');

    setState(() {
      namaController.text = prefs.getString('name') ?? '';
      usernameController.text = prefs.getString('username') ?? '';
      emailController.text = prefs.getString('email') ?? '';
      phoneController.text = prefs.getString('nomor_telepon') ?? '';
      userPhoto = prefs.getString('foto') ?? '';
      token = prefs.getString('token') ?? '';
    });
  }

  @override
  void dispose() {
    namaController.dispose();
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F6),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F4F6),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Profil Saya",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            /// FOTO PROFIL
            Center(
              child: CircleAvatar(
                radius: 38,
                backgroundColor: Colors.grey.shade300,
                backgroundImage: userPhoto.isNotEmpty
                    ? NetworkImage("$baseUrl/storage/$userPhoto")
                    : null,
                child: userPhoto.isEmpty
                    ? const Icon(Icons.person, size: 45, color: Colors.white)
                    : null,
              ),
            ),

            const SizedBox(height: 30),

            /// NAMA
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Nama Lengkap",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 8),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: namaController,
                readOnly: true,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// NO HP
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Nomor Handphone",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 8),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: phoneController,
                readOnly: true,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// EMAIL
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Email",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 8),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: emailController,
                readOnly: true,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// USERNAME
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Username",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 8),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: usernameController,
                readOnly: true,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 14,
                  ),
                ),
              ),
            ),

            const Spacer(),

            /// TOMBOL SIMPAN
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  _showEditProfileBottomSheet();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF7931E),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "UBAH PROFIL",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
