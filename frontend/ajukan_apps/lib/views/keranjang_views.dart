import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/cart_controller.dart';

class KeranjangViews extends StatefulWidget {
  const KeranjangViews({super.key});

  @override
  State<KeranjangViews> createState() => _KeranjangViewsState();
}

class _KeranjangViewsState extends State<KeranjangViews> {
  final cart = Get.put(CartController());
  final currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );

  @override
  void initState() {
    super.initState();
    cart.fetchKecamatan();
  }

  Future<void> _pickDateTime(
    BuildContext ctx,
    Map<String, dynamic> item,
    bool isStart,
  ) async {
    final id = item['satuan_waktu_id'] ?? (item['tipe_sewa'] == 'jam' ? 2 : 3);
    if (id == 1) {
      // titik handled inline in UI
      return;
    }

    DateTime initial = isStart
        ? item['tanggalMulai'] as DateTime
        : item['tanggalAkhir'] as DateTime;

    // pick date
    final pickedDate = await showDatePicker(
      context: ctx,
      initialDate: initial,
      firstDate: DateTime.now().subtract(const Duration(days: 0)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (pickedDate == null) return;

    if (id == 2) {
      // jam -> pick time as well
      final pickedTime = await showTimePicker(
        context: ctx,
        initialTime: TimeOfDay.fromDateTime(initial),
      );
      if (pickedTime == null) return;

      final selected = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );

      if (isStart) {
        cart.setTanggal(item['id_alat'], selected, item['tanggalAkhir']);
      } else {
        cart.setTanggal(item['id_alat'], item['tanggalMulai'], selected);
      }
    } else {
      // hari -> keep time from initial but update date
      final selected = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        initial.hour,
        initial.minute,
      );
      if (isStart) {
        cart.setTanggal(item['id_alat'], selected, item['tanggalAkhir']);
      } else {
        cart.setTanggal(item['id_alat'], item['tanggalMulai'], selected);
      }
    }
  }

  String currencyFormat(double v) => NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  ).format(v);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Keranjang',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(() {
        final items = cart.cartItems;
        if (items.isEmpty) {
          return const Center(child: Text('Keranjang masih kosong'));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (ctx, idx) {
                  final item = items[idx];
                  final gambar = (item['gambar_alat'] ?? '').toString();
                  final tarif =
                      double.tryParse(item['tarif'].toString()) ?? 0.0;
                  final jumlah = (item['jumlah'] ?? 1);
                  final mulai = item['tanggalMulai'] as DateTime;
                  final akhir = item['tanggalAkhir'] as DateTime;
                  final satuan =
                      item['satuan_waktu_id'] ??
                      (item['tipe_sewa'] == 'jam' ? 2 : 3);

                  final subtotal = cart.hitungSubtotal(item);
                  final durasi = cart.durasiText(item);

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: gambar.isNotEmpty
                                    ? Image.network(
                                        gambar,
                                        width: 72,
                                        height: 72,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Container(
                                          width: 72,
                                          height: 72,
                                          color: Colors.grey[200],
                                          child: const Icon(Icons.broken_image),
                                        ),
                                      )
                                    : Container(
                                        width: 72,
                                        height: 72,
                                        color: Colors.grey[200],
                                        child: const Icon(Icons.image),
                                      ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['nama_alat'] ?? '',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${currencyFormat(tarif)} / ${satuan == 2 ? 'Jam' : (satuan == 1 ? 'Titik' : 'Hari')}',
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () =>
                                        cart.removeById(item['id_alat']),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // jumlah + controls
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Text('Jumlah:'),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                    onPressed: () =>
                                        cart.decreaseQty(item['id_alat']),
                                  ),
                                  Text('$jumlah'),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline),
                                    onPressed: () =>
                                        cart.increaseQty(item['id_alat']),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Durasi: $durasi',
                                    style: const TextStyle(
                                      color: Colors.purple,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Subtotal: ${currencyFormat(subtotal)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Untuk satuan_titik: tampilkan kontrol input jumlah titik
                          if (satuan == 1) ...[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Jumlah Titik:'),
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.remove_circle_outline,
                                      ),
                                      onPressed: () {
                                        final current =
                                            (item['jumlah_titik'] ?? 1) as int;
                                        final next = (current > 1)
                                            ? current - 1
                                            : 1;
                                        cart.setJumlahTitik(
                                          item['id_alat'],
                                          next,
                                        );
                                      },
                                    ),
                                    SizedBox(
                                      width: 48,
                                      child: Center(
                                        child: Text(
                                          '${item['jumlah_titik'] ?? 1}',
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add_circle_outline,
                                      ),
                                      onPressed: () {
                                        final current =
                                            (item['jumlah_titik'] ?? 1) as int;
                                        cart.setJumlahTitik(
                                          item['id_alat'],
                                          current + 1,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ] else ...[
                            // tanggal mulai/akhir button (untuk jam/hari)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton.icon(
                                  onPressed: () =>
                                      _pickDateTime(context, item, true),
                                  icon: const Icon(
                                    Icons.calendar_today,
                                    size: 16,
                                  ),
                                  label: Text(
                                    DateFormat(
                                      'dd/MM/yyyy HH:mm',
                                    ).format(mulai),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: () =>
                                      _pickDateTime(context, item, false),
                                  icon: const Icon(
                                    Icons.calendar_today_outlined,
                                    size: 16,
                                  ),
                                  label: Text(
                                    DateFormat(
                                      'dd/MM/yyyy HH:mm',
                                    ).format(akhir),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: const BoxDecoration(color: Colors.white),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Pengiriman:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 12),
                      Obx(
                        () => Switch(
                          value: cart.isDelivery.value,
                          onChanged: (v) {
                            cart.setDelivery(v);
                            if (v) cart.fetchKecamatan();
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('Dikirim'),
                    ],
                  ),

                  Obx(() {
                    if (!cart.isDelivery.value) return const SizedBox.shrink();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        DropdownButtonFormField<Map<String, dynamic>>(
                          decoration: const InputDecoration(
                            labelText: 'Pilih Kecamatan',
                          ),
                          items: cart.kecamatanList.map((kec) {
                            final nama =
                                kec['nama_kecamatan'] ?? kec['nama'] ?? '-';
                            return DropdownMenuItem(
                              value: kec,
                              child: Text('$nama'),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) cart.selectKecamatan(val);
                          },
                        ),
                        const SizedBox(height: 8),
                        Obx(() {
                          if (cart.desaList.isEmpty)
                            return const SizedBox.shrink();
                          return DropdownButtonFormField<Map<String, dynamic>>(
                            decoration: const InputDecoration(
                              labelText: 'Pilih Desa',
                            ),
                            items: cart.desaList.map((desa) {
                              final nama =
                                  desa['nama_desa'] ?? desa['nama'] ?? '-';
                              return DropdownMenuItem(
                                value: desa,
                                child: Text(nama),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) cart.selectDesa(val);
                            },
                          );
                        }),
                        const SizedBox(height: 8),
                        TextField(
                          decoration: const InputDecoration(
                            labelText: 'Alamat lengkap',
                          ),
                          onChanged: (v) => cart.setAlamat(v),
                        ),
                        const SizedBox(height: 8),
                        Obx(
                          () => Text(
                            'Tarif pengiriman: ${currencyFormat(cart.tarifWilayah.value)}',
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // total & checkout
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Total: ${currencyFormat(cart.getTotal())}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      CartController.to.submitTransaksi();
                    },
                    child: const Text('Ajukan Sewa'),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
