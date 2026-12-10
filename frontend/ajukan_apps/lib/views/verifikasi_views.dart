import 'package:app_rent/views/home_admin_views.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_rent/constans.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:app_rent/views/home_alkal_views.dart';

class VerifikasiViews extends StatelessWidget {
  // final int idTransaksi;

  // const VerifikasiViews({Key? key, required this.idTransaksi})
  //   : super(key: key);

  final Map<String, dynamic> transaksi;

  const VerifikasiViews({Key? key, required this.transaksi}) : super(key: key);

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

  String fixUrl(String url) {
    return url.replaceAll("127.0.0.1", "10.0.2.2");
  }

  //verifikasi
  Future<void> verifikasiTransaksi(BuildContext context) async {
    // String? token;
    final id = transaksi['id_transaksi'];

    final url = Uri.parse(
      "https://apprent.tigao.id/api/transaksi/verifikasiAdmin/$id",
    );
    final response = await http.post(url);

    // final response = await http.get(
    //   // Uri.parse('https://apprent.tigao.id/api/transaksi'),
    //   Uri.parse('https://apprent.tigao.id/api/transaksi/verifikasi/$id'),
    //   headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    // );

    if (response.statusCode == 200) {
      Get.snackbar(
        "Berhasil",
        "Transaksi berhasil diverifikasi",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Pindah ke halaman HomeViews
      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomeAdminViews()),
          (route) => false,
        );
      });
    } else {
      Get.snackbar(
        "Gagal",
        "Tidak dapat memverifikasi transaksi",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final detailList = transaksi['detail'] as List<dynamic>;
    final kecamatan = transaksi['kecamatan']['nama_kecamatan'];
    final desa = transaksi['desa']['nama_desa'];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF000000)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Detail Sewa',
          style: TextStyle(
            color: Color(0xFF000000),
            fontWeight: FontWeight.bold,
            // fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Image.network(
                  "https://apprent.tigao.id/storage/${transaksi['user']['foto']}",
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

                const SizedBox(height: 8),
                Text(
                  transaksi['user']['name'],
                  style: TextStyle(
                    color: Color(0xFF1B1035),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 🧾 Judul
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Item yang disewaaa',
                style: TextStyle(
                  color: Color(0xFF1B1035),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 12),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: detailList.length,
              itemBuilder: (context, index) {
                final detail = detailList[index];
                // print("DETAIL IMAGE URL = ${fixUrl(detail['gambar'])}");
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    // leading: detail['gambar'] != null
                    //     ? Image.network(
                    //         detail['gambar'],
                    //         width: 50,
                    //         height: 50,
                    //         fit: BoxFit.cover,
                    //       )
                    //     : const Icon(Icons.image),
                    minLeadingWidth: 60,
                    leading: SizedBox(
                      width: 60,
                      height: 60,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          detail['gambar'],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            print("Gagal memuat gambar: $error");
                            return const Icon(Icons.image, size: 60);
                          },
                        ),
                      ),
                    ),
                    title: Text(detail['nama_alat'] ?? '-'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Harga: Rp ${detail['harga']}'),
                        Text('Jumlah: ${detail['jumlah']}'),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Alamat Pengiriman',
                style: TextStyle(
                  color: Color(0xFF1B1035),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${transaksi['alamat_transaksi']}, Desa ${transaksi['desa']['nama_desa']}, Kecamatan ${transaksi['kecamatan']['nama_kecamatan']}',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  formatRupiah(transaksi['total_transaksi'] ?? 0),
                  style: TextStyle(
                    color: Color(0xFF1B1035),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    verifikasiTransaksi(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3C0B87),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 10,
                    ),
                  ),
                  child: const Text(
                    'VERIFIKASI',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemSewa extends StatelessWidget {
  final String image;
  final String name;
  final String price;
  final String qty;

  const _ItemSewa({
    required this.image,
    required this.name,
    required this.price,
    required this.qty,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(image, width: 60, height: 60, fit: BoxFit.contain),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Color(0xFF1B1035),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            qty,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B1035),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
