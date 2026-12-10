import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartController {
  // Ganti BASE_URL ini sesuai server Laravel kamu
  static const String BASE_URL = 'https://apprent.tigao.id';

  // Struktur cartItems:
  // {
  //   'id_alat': int,
  //   'nama_alat': String,
  //   'tarif': double,
  //   'satuan_waktu_id': int,
  //   'gambar': String (full url),
  //   'quantity': int,
  //   'startDateTime': DateTime? ,
  //   'endDateTime': DateTime?
  // }
  static List<Map<String, dynamic>> cartItems = [];

  // --------------------
  // Add item to cart
  // - `alatFromApi` adalah map langsung dari backend (contoh keys: id_alat, nama_alat, tarif, satuan_waktu_id, gambar_alat)
  // - optional `quantity` default 1
  // --------------------
  static Future<void> addToCart(
    Map<String, dynamic> alatFromApi, {
    int quantity = 1,
  }) async {
    if (alatFromApi == null) return;

    final int id = (alatFromApi['id_alat'] is int)
        ? alatFromApi['id_alat']
        : int.parse(alatFromApi['id_alat'].toString());
    final String nama = alatFromApi['nama_alat']?.toString() ?? '';
    final double tarif =
        double.tryParse(alatFromApi['tarif']?.toString() ?? '0') ?? 0;
    final int satuan = (alatFromApi['satuan_waktu_id'] is int)
        ? alatFromApi['satuan_waktu_id']
        : int.tryParse(alatFromApi['satuan_waktu_id']?.toString() ?? '1') ?? 1;
    final String gambarPath =
        alatFromApi['gambar_alat']?.toString() ??
        alatFromApi['gambar']?.toString() ??
        '';

    // bangun URL gambar lengkap
    final String gambarUrl = gambarPath.startsWith('http')
        ? gambarPath
        : '${BASE_URL.replaceAll(RegExp(r'/$'), '')}/storage/$gambarPath';

    final index = cartItems.indexWhere((e) => e['id_alat'] == id);
    if (index >= 0) {
      // jika sudah ada, cukup tambah quantity
      cartItems[index]['quantity'] =
          (cartItems[index]['quantity'] ?? 0) + quantity;
    } else {
      cartItems.add({
        'id_alat': id,
        'nama_alat': nama,
        'tarif': tarif,
        'satuan_waktu_id': satuan,
        'gambar': gambarUrl,
        'quantity': quantity,
        'startDateTime': null,
        'endDateTime': null,
      });
    }

    await saveCart();
  }

  // --------------------
  // Remove by id_alat
  // --------------------
  static Future<void> removeItemById(int idAlat) async {
    cartItems.removeWhere((e) => e['id_alat'] == idAlat);
    await saveCart();
  }

  // --------------------
  // Increase / decrease by id_alat
  // --------------------
  static Future<void> increaseQuantityById(int idAlat) async {
    final idx = cartItems.indexWhere((e) => e['id_alat'] == idAlat);
    if (idx >= 0) {
      cartItems[idx]['quantity'] = (cartItems[idx]['quantity'] ?? 0) + 1;
      await saveCart();
    }
  }

  static Future<void> decreaseQuantityById(int idAlat) async {
    final idx = cartItems.indexWhere((e) => e['id_alat'] == idAlat);
    if (idx >= 0) {
      final current = cartItems[idx]['quantity'] ?? 1;
      if (current > 1) {
        cartItems[idx]['quantity'] = current - 1;
      } else {
        cartItems.removeAt(idx);
      }
      await saveCart();
    }
  }

  // --------------------
  // Set start/end DateTime for an item by id_alat
  // --------------------
  static Future<void> setStartDateTime(int idAlat, DateTime dt) async {
    final idx = cartItems.indexWhere((e) => e['id_alat'] == idAlat);
    if (idx >= 0) {
      cartItems[idx]['startDateTime'] = dt;
      await saveCart();
    }
  }

  static Future<void> setEndDateTime(int idAlat, DateTime dt) async {
    final idx = cartItems.indexWhere((e) => e['id_alat'] == idAlat);
    if (idx >= 0) {
      cartItems[idx]['endDateTime'] = dt;
      await saveCart();
    }
  }

  // --------------------
  // Save / Load / Clear
  // --------------------
  static Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> saveList = cartItems.map((item) {
      return {
        'id_alat': item['id_alat'],
        'nama_alat': item['nama_alat'],
        'tarif': item['tarif'],
        'satuan_waktu_id': item['satuan_waktu_id'],
        'gambar': item['gambar'],
        'quantity': item['quantity'],
        'startDateTime': item['startDateTime'] != null
            ? (item['startDateTime'] as DateTime).toIso8601String()
            : null,
        'endDateTime': item['endDateTime'] != null
            ? (item['endDateTime'] as DateTime).toIso8601String()
            : null,
      };
    }).toList();

    await prefs.setString('cartItems', jsonEncode(saveList));
  }

  static Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString('cartItems');
    if (jsonStr == null) {
      cartItems = [];
      return;
    }

    try {
      final List decoded = jsonDecode(jsonStr);
      cartItems = decoded.map<Map<String, dynamic>>((raw) {
        final Map m = Map<String, dynamic>.from(raw);
        return {
          'id_alat': m['id_alat'],
          'nama_alat': m['nama_alat'],
          'tarif': (m['tarif'] is num)
              ? (m['tarif'] as num).toDouble()
              : double.tryParse(m['tarif']?.toString() ?? '0') ?? 0,
          'satuan_waktu_id': m['satuan_waktu_id'],
          'gambar': m['gambar'],
          'quantity': m['quantity'] ?? 1,
          'startDateTime': m['startDateTime'] != null
              ? DateTime.parse(m['startDateTime'])
              : null,
          'endDateTime': m['endDateTime'] != null
              ? DateTime.parse(m['endDateTime'])
              : null,
        };
      }).toList();
    } catch (_) {
      cartItems = [];
    }
  }

  static Future<void> clearCart() async {
    cartItems.clear();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cartItems');
  }

  // --------------------
  // Helper: total calculation (menghitung tarif * quantity)
  // - kalau butuh durasi (jam/hari) per item, lakukan di UI sebelum checkout
  // --------------------
  static double getCartTotalSimple() {
    double total = 0;
    for (var it in cartItems) {
      final tarif = (it['tarif'] is num)
          ? (it['tarif'] as num).toDouble()
          : double.tryParse(it['tarif']?.toString() ?? '0') ?? 0;
      final qty = (it['quantity'] ?? 1);
      total += tarif * qty;
    }
    return total;
  }
}
