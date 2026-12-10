import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartController {
  static List<Map<String, dynamic>> cartItems = [];

  // Muat keranjang dari lokal
  static Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = prefs.getString('cart');

    if (cartData != null) {
      final List<dynamic> decoded = jsonDecode(cartData);

      cartItems = decoded.map<Map<String, dynamic>>((item) {
        return {
          ...item,
          'startDateTime': item['startDateTime'] != null
              ? DateTime.parse(item['startDateTime'])
              : null,
          'endDateTime': item['endDateTime'] != null
              ? DateTime.parse(item['endDateTime'])
              : null,
        };
      }).toList();
    }
  }

  /// Simpan keranjang ke lokal
  static Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      cartItems.map((item) {
        return {
          ...item,
          'startDateTime': item['startDateTime']?.toIso8601String(),
          'endDateTime': item['endDateTime']?.toIso8601String(),
        };
      }).toList(),
    );
    await prefs.setString('cart', encoded);
  }

  /// Tambah item ke keranjang
  static Future<void> addToCart(Map<String, dynamic> item) async {
    final existingIndex = cartItems.indexWhere(
      (cartItem) =>
          cartItem['id'] == item['id'] &&
          cartItem['name'] == (item['nama_alat'] ?? 'Tanpa nama'),
    );

    if (existingIndex != -1) {
      cartItems[existingIndex]['quantity']++;
    } else {
      cartItems.add({
        'id': item['id'],
        'name': item['nama_alat'] ?? 'Tanpa nama',
        'price': double.tryParse(item['tarif'].toString()) ?? 0.0,
        'satuan_waktu_id': item['satuan_waktu_id'] ?? 3, // 2 = jam, 3 = hari
        'images': item['gambar'] != null
            ? "http://127.0.0.1:8000/storage/${item['gambar_alat']}"
            : null,
        'quantity': 1,
        'startDateTime': null,
        'endDateTime': null,
      });
    }
    await saveCart();
  }

  /// Tambah quantity
  static Future<void> increaseQuantity(String name) async {
    final index = cartItems.indexWhere((item) => item['name'] == name);
    if (index != -1) {
      cartItems[index]['quantity']++;
      await saveCart();
    }
  }

  /// Kurangi quantity
  static Future<void> decreaseQuantity(String name) async {
    final index = cartItems.indexWhere((item) => item['name'] == name);
    if (index != -1 && cartItems[index]['quantity'] > 1) {
      cartItems[index]['quantity']--;
      await saveCart();
    }
  }

  /// Hapus item
  static Future<void> removeItem(String name) async {
    cartItems.removeWhere((item) => item['name'] == name);
    await saveCart();
  }

  /// Hapus semua
  static Future<void> clearCart() async {
    cartItems.clear();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart');
  }
}
