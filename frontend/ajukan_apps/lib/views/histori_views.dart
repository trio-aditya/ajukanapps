import 'dart:convert';
import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:app_rent/constans.dart';
import 'package:app_rent/views/home_views.dart';
import 'package:app_rent/views/pembayaran_views.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoriViews extends StatefulWidget {
  const HistoriViews({super.key});

  @override
  State<HistoriViews> createState() => _HistoriViewsState();
}

class _HistoriViewsState extends State<HistoriViews> {
  List transaksiList = [];
  bool isLoading = true;
  String? token;

  // Format rupiah
  String formatRupiah(dynamic number) {
    final formatCurrency = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );
    return formatCurrency.format(double.tryParse(number.toString()) ?? 0);
  }

  @override
  void initState() {
    super.initState();
    getTokenAndFetchData();
  }

  Future<void> getTokenAndFetchData() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
    if (token != null) {
      fetchTransaksi();
    } else {
      setState(() => isLoading = false);
    }
  }

  Future<void> fetchTransaksi() async {
    try {
      final response = await http.get(
        // Uri.parse('http://10.0.2.2:8000/api/transaksi'),
        Uri.parse('https://apprent.tigao.id/api/transaksi'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          transaksiList = data['data'] ?? [];
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
        debugPrint('Gagal memuat data transaksi: ${response.body}');
      }
    } catch (e) {
      setState(() => isLoading = false);
      debugPrint('Error: $e');
    }
  }

  // 🔹 Widget utama
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Histori',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : transaksiList.isEmpty
          ? const Center(child: Text('Belum ada transaksi.'))
          : SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  child: Column(
                    children: transaksiList
                        .map(
                          (transaksi) => buildTransaksiCard(context, transaksi),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
    );
  }

  // 🔹 Card untuk setiap transaksi
  Widget buildTransaksiCard(BuildContext context, dynamic transaksi) {
    final List detailList = (transaksi['detail'] ?? []) as List;
    final String statusColor = transaksi['status_color'] ?? 'gray';
    final int statusId = transaksi['status_id_transaksi'] ?? 1;
    final String statusText = transaksi['status'] ?? 'Tidak diketahui';
    final total = transaksi['total_transaksi'] ?? '0';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔸 List alat yang disewa
          for (final item in detailList)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.network(
                    item['gambar'],
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      print("Gagal memuat gambar: $error");
                      return const Icon(
                        Icons.broken_image,
                        size: 50,
                        color: Colors.grey,
                      );
                    },
                  ),

                  const SizedBox(width: 12),

                  // Nama & harga alat
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['nama_alat'].toString(),
                          style: secondaryTextStyle.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          formatRupiah(item['harga']),
                          style: secondaryTextStyle.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Jumlah alat
                  Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      item['jumlah'].toString(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 8),
          const Divider(),
          const SizedBox(height: 8),

          // 🔹 Total & Status / Tombol
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Total ${detailList.length} Alat: ${formatRupiah(total)}",
                style: secondaryTextStyle.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              if (statusId == 1) ...[
                Align(
                  alignment: Alignment.centerRight,
                  child: _statusBadge(statusText, Colors.orange),
                ),
              ] else if (statusId == 2) ...[
                Align(
                  alignment: Alignment.centerRight,
                  child: _statusBadge(statusText, Colors.orange),
                ),
              ] else if (statusId == 3) ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PembayaranViews(
                            order: {
                              'id': transaksi['id'],
                              'total': transaksi['total_transaksi'],
                              'items': transaksi['detail'],
                            },
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryButtonColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "LAKUKAN PEMBAYARAN",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ] else if (statusId == 4) ...[
                Align(
                  alignment: Alignment.centerRight,
                  child: _statusBadge(statusText, Colors.green),
                ),
              ] else if (statusId == 5) ...[
                Align(
                  alignment: Alignment.centerRight,
                  child: _statusBadge(statusText, Colors.green),
                ),
              ] else if (statusId == 6) ...[
                Align(
                  alignment: Alignment.centerRight,
                  child: _statusBadge(statusText, Colors.green),
                ),
              ] else if (statusId == 99) ...[
                Align(
                  alignment: Alignment.centerRight,
                  child: _statusBadge(statusText, Colors.red),
                ),
              ] else ...[
                Align(
                  alignment: Alignment.centerRight,
                  child: _statusBadge('Status Tidak Diketahui', Colors.grey),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  // 🔹 Widget badge status
  Widget _statusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
