import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class TentangAplikasiViews extends StatelessWidget {
  const TentangAplikasiViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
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
          "Tentang Aplikasi",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Logo Aplikasi
            Image.asset('assets/image/logo.png', width: 120),

            const SizedBox(height: 10),

            const Text(
              "Versi 1.0.0",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 10),

            const Divider(
              color: Color.fromARGB(255, 207, 108, 15),
              thickness: 2,
            ),

            const SizedBox(height: 10),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "AjukanApps merupakan aplikasi layanan pengajuan pembuatan dan pembaruan aplikasi bagi Organisasi Perangkat Daerah (OPD) melalui Diskominfo, guna mempermudah proses pengajuan, verifikasi, dan tindak lanjut kebutuhan pengembangan aplikasi secara digital.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, height: 1.6),
                ),
              ),
            ),

            const SizedBox(height: 20),

            _infoTile(
              Icons.business_outlined,
              "Pengguna",
              "Organisasi Perangkat Daerah (OPD) sebagai pemohon dan Dinas Komunikasi dan Informatika (Diskominfo) sebagai pengelola serta pengembang aplikasi.",
            ),

            _infoTile(
              Icons.apartment_outlined,
              "Fungsi Utama",
              "Memfasilitasi pengajuan pembuatan aplikasi baru dan pembaruan aplikasi oleh OPD, serta mendukung proses verifikasi, pengelolaan, dan tindak lanjut permohonan oleh Diskominfo.",
            ),

            _infoTile(
              Icons.assignment_turned_in_outlined,
              "Tujuan",
              "Mempermudah dan menstandarkan proses pengajuan kebutuhan aplikasi dari OPD kepada Diskominfo agar lebih terstruktur, transparan, dan terdokumentasi secara digital.",
            ),

            _infoTile(
              Icons.analytics_outlined,
              "Manfaat",
              "Meningkatkan efektivitas koordinasi antara OPD dan Diskominfo, mempercepat penyampaian kebutuhan pengembangan aplikasi, serta memudahkan pemantauan status dan tindak lanjut pengajuan.",
            ),

            const SizedBox(height: 25),

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "© 2026 Diskominfo Kab. Lampung Utara. \nAll Rights Reserved.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),

                const SizedBox(height: 6),

                RichText(
                  textAlign: TextAlign.center,
                  softWrap: true,
                  text: TextSpan(
                    style: const TextStyle(
                      color: Color(0xFF757575),
                      fontSize: 11,
                    ),
                    children: [
                      const TextSpan(text: "Developed by "),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: InkWell(
                          onTap: _openWebsite,
                          child: const Text(
                            "Trio Aditya",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.orange.shade100,
          child: Icon(icon, color: Colors.orange),
        ),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }

  Future<void> _openWebsite() async {
    final Uri url = Uri.parse('https://portfolio.tigao.id/');

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
