import 'package:app_rent/views/home_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/controllers/cart_controller.dart';
import 'package:app_rent/constans.dart';
import 'package:intl/intl.dart';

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
    int days = hours ~/ 24;
    int remainHours = (hours % 24).round();
    if (days > 0) {
      return "$days hari ${remainHours > 0 ? '$remainHours jam' : ''}";
    } else {
      return "$remainHours jam";
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartItems = CartController.cartItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Keranjang',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeViews()),
            );
          },
        ),
      ),
      body: cartItems.isEmpty
          ? const Center(child: Text("Keranjang masih kosong"))
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    for (var item in cartItems)
                      Container(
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
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: item['images'] != null
                                      ? Image.network(
                                          item['images'],
                                          width: 60,
                                          height: 60,
                                          fit: BoxFit.cover,
                                        )
                                      : const Icon(
                                          Icons.broken_image,
                                          size: 60,
                                          color: Colors.grey,
                                        ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['name'],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "Rp${formatter.format(item['price'])} / ${item['satuan_waktu_id'] == 2 ? 'Jam' : 'Hari'}",
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.remove_circle_outline,
                                        color: Colors.deepPurple,
                                      ),
                                      onPressed: () async {
                                        await CartController.decreaseQuantity(
                                          item['name'],
                                        );
                                        setState(() {});
                                      },
                                    ),
                                    Text("${item['quantity']}"),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add_circle_outline,
                                        color: Colors.deepPurple,
                                      ),
                                      onPressed: () async {
                                        await CartController.increaseQuantity(
                                          item['name'],
                                        );
                                        setState(() {});
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.redAccent,
                                      ),
                                      onPressed: () async {
                                        await CartController.removeItem(
                                          item['name'],
                                        );
                                        setState(() {});
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // Durasi sewa
                            Row(
                              children: [
                                Expanded(
                                  child: _dateSelector(
                                    context,
                                    label: 'Mulai',
                                    dateTime: item['startDateTime'],
                                    onSelect: (dateTime) async {
                                      setState(() {
                                        item['startDateTime'] = dateTime;
                                      });
                                      await CartController.saveCart();
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: _dateSelector(
                                    context,
                                    label: 'Selesai',
                                    dateTime: item['endDateTime'],
                                    onSelect: (dateTime) async {
                                      if (item['startDateTime'] != null &&
                                          dateTime.isBefore(
                                            item['startDateTime'],
                                          )) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Tanggal selesai tidak boleh sebelum tanggal mulai",
                                            ),
                                          ),
                                        );
                                        return;
                                      }
                                      setState(() {
                                        item['endDateTime'] = dateTime;
                                      });
                                      await CartController.saveCart();
                                    },
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),
                            Builder(
                              builder: (context) {
                                double rentalHours = 1;
                                if (item['startDateTime'] != null &&
                                    item['endDateTime'] != null) {
                                  final diff =
                                      (item['endDateTime'] as DateTime)
                                          .difference(item['startDateTime'])
                                          .inMinutes /
                                      60;
                                  rentalHours = diff > 0 ? diff : 1;
                                }

                                final double totalPerItem =
                                    (item['satuan_waktu_id'] == 2
                                            ? item['price'] *
                                                  item['quantity'] *
                                                  rentalHours
                                            : item['price'] *
                                                  item['quantity'] *
                                                  (rentalHours / 24).ceil())
                                        .toDouble();

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Durasi: ${formatDuration(rentalHours)}",
                                      style: const TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Total: Rp${formatter.format(totalPerItem)}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _dateSelector(
    BuildContext context, {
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
            final fullDate = DateTime(
              pickedDate.year,
              pickedDate.month,
              pickedDate.day,
              pickedTime.hour,
              pickedTime.minute,
            );
            onSelect(fullDate);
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
    final total = CartController.cartItems.fold(0.0, (sum, item) {
      double rentalHours = 1;
      if (item['startDateTime'] != null && item['endDateTime'] != null) {
        final diff =
            (item['endDateTime'] as DateTime)
                .difference(item['startDateTime'])
                .inMinutes /
            60;
        rentalHours = diff > 0 ? diff : 1;
      }
      final subtotal =
          (item['satuan_waktu_id'] == 2
                  ? item['price'] * item['quantity'] * rentalHours
                  : item['price'] *
                        item['quantity'] *
                        (rentalHours / 24).ceil())
              .toDouble();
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
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryButtonColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text(
              "Ajukan Sewa",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
