import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditTransaksiViews extends StatelessWidget {
  final int idTransaksi;

  const EditTransaksiViews({Key? key, required this.idTransaksi})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Di sini kamu bisa ambil data detail transaksi dari API atau controller GetX
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ID Transaksi: $idTransaksi',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Tambahkan form edit sesuai kebutuhan
            ElevatedButton(
              onPressed: () {
                // Simpan perubahan transaksi
              },
              child: const Text('Simpan Perubahan'),
            ),
          ],
        ),
      ),
    );
  }
}
