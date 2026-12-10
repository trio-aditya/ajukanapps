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
  final cart = Get.put(
    CartController(),
  ); // pastikan ini dipanggil sekali di app
  final currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );

  @override
  void initState() {
    super.initState();
    // fetch kecamatan (butuh token saved after login)
    cart.fetchKecamatan();
  }

  Future<void> _pickDateTime(
    BuildContext ctx,
    Map<String, dynamic> item,
    bool isStart,
  ) async {
    DateTime initial =
        (isStart ? item['tanggalMulai'] : item['tanggalAkhir']) ??
        DateTime.now();

    final pickedDate = await showDatePicker(
      context: ctx,
      initialDate: initial,
      firstDate: DateTime.now().subtract(const Duration(days: 0)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (pickedDate == null) return;

    if (item['tipe_sewa'] == 'perjam') {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Sewa')),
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

                  // compute durasi readable
                  String durasiText() {
                    if (item['tipe_sewa'] == 'jam') {
                      final mins = akhir.difference(mulai).inMinutes;
                      final hours = (mins / 60).ceil();
                      return '$hours jam';
                    } else {
                      final days = akhir.difference(mulai).inDays;
                      return '${(days <= 0) ? 1 : days} hari';
                    }
                  }

                  final subtotal =
                      tarif *
                      jumlah *
                      ((item['tipe_sewa'] == 'jam')
                          ? ((akhir.difference(mulai).inMinutes / 60)
                                .ceil()
                                .clamp(1, 9999))
                          : ((akhir.difference(mulai).inDays <= 0)
                                ? 1
                                : akhir.difference(mulai).inDays));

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
                              // image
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
                                      '${currencyFormat(tarif)} / ${item['tipe_sewa'] == 'jam' ? 'Jam' : 'Hari'}',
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
                                    'Durasi: ${durasiText()}',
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
                          // tanggal mulai/akhir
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
                                  DateFormat('dd/MM/yyyy HH:mm').format(mulai),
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
                                  DateFormat('dd/MM/yyyy HH:mm').format(akhir),
                                ),
                              ),
                            ],
                          ),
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
                            // if enabled, ensure kecamatanList loaded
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
                        // kecamatan dropdown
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
                        // desa dependent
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
                      // validate before checkout
                      // if (cart.isDelivery.value) {
                      //   if (cart.selectedKecamatan == null ||
                      //       cart.selectedDesa == null ||
                      //       cart.alamatLengkap.value.trim().isEmpty) {
                      //     ScaffoldMessenger.of(context).showSnackBar(
                      //       const SnackBar(
                      //         content: Text('Lengkapi data pengiriman'),
                      //       ),
                      //     );
                      //     return;
                      //   }
                      // }
                      // TODO: panggil API checkout, kirim token, dsb.
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   const SnackBar(content: Text('Checkout (placeholder)')),
                      // );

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

  String currencyFormat(double v) => NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  ).format(v);
}
