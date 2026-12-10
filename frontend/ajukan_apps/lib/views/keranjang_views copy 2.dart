import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:app_rent/controllers/cart_controller.dart';
import 'package:app_rent/views/home_views.dart';
import 'package:app_rent/constans.dart';

class KeranjangViews extends StatefulWidget {
  const KeranjangViews({super.key});

  @override
  State<KeranjangViews> createState() => _KeranjangViewsState();
}

class _KeranjangViewsState extends State<KeranjangViews> {
  final formatter = NumberFormat.decimalPattern('id');

  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  Future<void> _loadCart() async {
    await CartController.loadCart();
    setState(() {});
  }

  String formatDuration(double hours) {
    final days = hours ~/ 24;
    final remainHours = (hours % 24).round();
    if (days > 0)
      return "$days hari ${remainHours > 0 ? '$remainHours jam' : ''}";
    return "$remainHours jam";
  }

  @override
  Widget build(BuildContext context) {
    final items = CartController.cartItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Keranjang',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeViews()),
          ),
        ),
      ),
      body: items.isEmpty
          ? const Center(child: Text('Keranjang masih kosong'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return _cartItemCard(item);
              },
            ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _cartItemCard(Map<String, dynamic> item) {
    final int id = item['id_alat'];
    final String name = item['nama_alat'] ?? '';
    final double tarif = (item['tarif'] is num)
        ? (item['tarif'] as num).toDouble()
        : double.tryParse(item['tarif']?.toString() ?? '0') ?? 0;
    final int satuan = item['satuan_waktu_id'] ?? 1;
    final int qty = item['quantity'] ?? 1;
    final DateTime? start = item['startDateTime'];
    final DateTime? end = item['endDateTime'];
    final String gambar = item['gambar'] ?? '';

    double rentalHours = 1;
    if (start != null && end != null) {
      final diffMinutes = end.difference(start).inMinutes;
      rentalHours = (diffMinutes / 60);
      if (rentalHours <= 0) rentalHours = 1;
    }

    final double subtotal = (satuan == 2)
        ? tarif * qty * rentalHours
        : tarif * qty * (rentalHours / 24).ceil();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 60,
                  height: 60,
                  child: gambar.isNotEmpty
                      ? Image.network(
                          gambar,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey.shade200,
                              alignment: Alignment.center,
                              child: const Icon(Icons.image_not_supported),
                            );
                          },
                        )
                      : Container(
                          color: Colors.grey.shade200,
                          alignment: Alignment.center,
                          child: const Icon(Icons.image_not_supported),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Rp${formatter.format(tarif)} / ${satuan == 2 ? 'Jam' : 'Hari'}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.remove_circle_outline,
                      color: Colors.deepPurple,
                    ),
                    onPressed: () async {
                      await CartController.decreaseQuantityById(id);
                      setState(() {});
                    },
                  ),
                  Text('$qty'),
                  IconButton(
                    icon: const Icon(
                      Icons.add_circle_outline,
                      color: Colors.deepPurple,
                    ),
                    onPressed: () async {
                      await CartController.increaseQuantityById(id);
                      setState(() {});
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await CartController.removeItemById(id);
                      setState(() {});
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // date selectors
          Row(
            children: [
              Expanded(
                child: _dateSelector(
                  label: 'Mulai',
                  dateTime: start,
                  onSelect: (dt) async {
                    await CartController.setStartDateTime(id, dt);
                    setState(() {});
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _dateSelector(
                  label: 'Selesai',
                  dateTime: end,
                  onSelect: (dt) async {
                    // validate
                    if (start != null && dt.isBefore(start)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Tanggal selesai tidak boleh sebelum tanggal mulai',
                          ),
                        ),
                      );
                      return;
                    }
                    await CartController.setEndDateTime(id, dt);
                    setState(() {});
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),
          Text(
            "Durasi: ${formatDuration(rentalHours)}",
            style: const TextStyle(
              color: Colors.deepPurple,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Total: Rp${formatter.format(subtotal)}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _dateSelector({
    required String label,
    required DateTime? dateTime,
    required Function(DateTime) onSelect,
  }) {
    return GestureDetector(
      onTap: () async {
        final pickedDate = await showDatePicker(
          context: context,
          initialDate: dateTime ?? DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime(2100),
        );
        if (pickedDate != null) {
          final pickedTime = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
          );
          if (pickedTime != null) {
            final dt = DateTime(
              pickedDate.year,
              pickedDate.month,
              pickedDate.day,
              pickedTime.hour,
              pickedTime.minute,
            );
            onSelect(dt);
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.access_time, color: Colors.deepPurple, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                dateTime == null
                    ? label
                    : DateFormat('dd MMM yyyy HH:mm').format(dateTime),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    // gunakan perhitungan per item (satuan & durasi)
    final total = CartController.cartItems.fold<double>(0, (sum, it) {
      final tarif = (it['tarif'] is num)
          ? (it['tarif'] as num).toDouble()
          : double.tryParse(it['tarif']?.toString() ?? '0') ?? 0;
      final qty = it['quantity'] ?? 1;
      final start = it['startDateTime'];
      final end = it['endDateTime'];
      double rentalHours = 1;
      if (start != null && end != null) {
        final diffMin = (end as DateTime)
            .difference(start as DateTime)
            .inMinutes;
        rentalHours = diffMin / 60;
        if (rentalHours <= 0) rentalHours = 1;
      }
      final satuan = it['satuan_waktu_id'] ?? 1;
      final subtotal = (satuan == 2)
          ? tarif * qty * rentalHours
          : tarif * qty * (rentalHours / 24).ceil();
      return sum + subtotal;
    });

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              "Total: Rp${formatter.format(total)}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: kirim checkout ke API dengan token
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Ajukan Sewa (placeholder)')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryButtonColor,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: const Text(
              'Ajukan Sewa',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
