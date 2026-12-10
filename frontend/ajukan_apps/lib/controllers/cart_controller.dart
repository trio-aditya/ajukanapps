import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CartController extends GetxController {
  static CartController get to => Get.find();

  final cartItems = <Map<String, dynamic>>[].obs;

  final isDelivery = false.obs;
  final kecamatanList = <Map<String, dynamic>>[].obs;
  final desaList = <Map<String, dynamic>>[].obs;
  Map<String, dynamic>? selectedKecamatan;
  Map<String, dynamic>? selectedDesa;
  final alamatLengkap = ''.obs;
  final tarifWilayah = 0.0.obs;

  String storageBase = 'https://apprent.tigao.id/storage/';

  @override
  void onInit() {
    super.onInit();
    fetchKecamatan();
  }

  // ======= ADD / REMOVE / QTY =======
  void addToCart(Map<String, dynamic> alat) {
    // ambil id satuan dengan fallback
    final id = alat['id_alat'] ?? alat['id'] ?? alat['idAlat'];
    final nama = alat['nama_alat'] ?? alat['nama'] ?? '';
    final rawTarif = alat['tarif'] ?? alat['price'] ?? alat['harga'] ?? '0';
    final tarif = double.tryParse(rawTarif.toString()) ?? 0.0;
    final gambarRaw = alat['gambar_alat'] ?? alat['gambar'] ?? '';
    final gambar = (gambarRaw.toString().isEmpty)
        ? ''
        : _ensureFullImageUrl(gambarRaw.toString());

    // coba ambil satuan dari nested object atau field langsung
    int satuanWaktuId;
    try {
      satuanWaktuId =
          alat['satuan_waktu']['id_satuan_waktu'] ??
          alat['satuan_waktu_id'] ??
          alat['id_satuan_waktu'] ??
          3;
      if (satuanWaktuId is! int) {
        satuanWaktuId = int.tryParse(satuanWaktuId.toString()) ?? 3;
      }
    } catch (_) {
      satuanWaktuId = alat['satuan_waktu_id'] ?? alat['id_satuan_waktu'] ?? 3;
      if (satuanWaktuId is! int) {
        satuanWaktuId = int.tryParse(satuanWaktuId.toString()) ?? 3;
      }
    }

    final tipeSewa = (satuanWaktuId == 2)
        ? 'jam'
        : (satuanWaktuId == 1 ? 'titik' : 'hari');

    final idx = cartItems.indexWhere((it) => it['id_alat'] == id);
    if (idx != -1) {
      cartItems[idx]['jumlah'] = (cartItems[idx]['jumlah'] ?? 1) + 1;
      cartItems.refresh();
      return;
    }

    final now = DateTime.now();
    final defaultAkhir = (satuanWaktuId == 2)
        ? now.add(const Duration(hours: 1))
        : now.add(const Duration(days: 1));

    final newItem = {
      'id_alat': id,
      'nama_alat': nama,
      'tarif': tarif,
      'gambar_alat': gambar,
      'satuan_waktu_id': satuanWaktuId,
      'nama_satuan_waktu': (satuanWaktuId == 1)
          ? 'titik'
          : (satuanWaktuId == 2 ? 'jam' : 'hari'),
      'tipe_sewa': tipeSewa,
      'jumlah': 1,
      'tanggalMulai': now,
      'tanggalAkhir': defaultAkhir,
      // untuk titik: simpan jumlah_titik default 1
      'jumlah_titik': (satuanWaktuId == 1) ? 1 : null,
    };

    cartItems.add(newItem);
  }

  String _ensureFullImageUrl(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    if (path.startsWith('/storage/')) {
      final trimmed = path.replaceFirst('/storage/', '');
      return storageBase + trimmed;
    }
    return storageBase + path;
  }

  void increaseQty(int idAlat) {
    final idx = cartItems.indexWhere((it) => it['id_alat'] == idAlat);
    if (idx != -1) {
      cartItems[idx]['jumlah'] = (cartItems[idx]['jumlah'] ?? 1) + 1;
      cartItems.refresh();
    }
  }

  void decreaseQty(int idAlat) {
    final idx = cartItems.indexWhere((it) => it['id_alat'] == idAlat);
    if (idx != -1) {
      final q = (cartItems[idx]['jumlah'] ?? 1);
      if (q > 1) {
        cartItems[idx]['jumlah'] = q - 1;
      } else {
        cartItems.removeAt(idx);
      }
      cartItems.refresh();
    }
  }

  void removeById(int idAlat) {
    cartItems.removeWhere((it) => it['id_alat'] == idAlat);
    cartItems.refresh();
  }

  // ======= TANGGAL / TITIK =======
  // set tanggal (full pair)
  void setTanggal(int idAlat, DateTime mulai, DateTime akhir) {
    final idx = cartItems.indexWhere((it) => it['id_alat'] == idAlat);
    if (idx != -1) {
      cartItems[idx]['tanggalMulai'] = mulai;
      cartItems[idx]['tanggalAkhir'] = akhir;
      cartItems.refresh();
    }
  }

  // set jumlah titik (satuan_waktu_id == 1)
  void setJumlahTitik(int idAlat, int nilai) {
    final idx = cartItems.indexWhere((it) => it['id_alat'] == idAlat);
    if (idx != -1) {
      cartItems[idx]['jumlah_titik'] = (nilai < 1) ? 1 : nilai;
      cartItems.refresh();
    }
  }

  // ======= PENGIRIMAN =======
  void setDelivery(bool value) {
    isDelivery.value = value;
    if (!value) {
      selectedKecamatan = null;
      selectedDesa = null;
      alamatLengkap.value = '';
      tarifWilayah.value = 0.0;
      desaList.clear();
    }
  }

  Future<void> fetchKecamatan() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) return;
      final resp = await http.get(
        Uri.parse('https://apprent.tigao.id/api/kecamatan'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        if (data is Map && data.containsKey('data')) {
          final list = data['data'] as List;
          kecamatanList.value = List<Map<String, dynamic>>.from(list);
        } else if (data is List) {
          kecamatanList.value = List<Map<String, dynamic>>.from(data);
        }
      }
    } catch (e) {
      print('fetchKecamatan error: $e');
    }
  }

  void selectKecamatan(Map<String, dynamic> kec) {
    selectedKecamatan = kec;
    if (kec.containsKey('desa') && kec['desa'] is List) {
      desaList.value = List<Map<String, dynamic>>.from(kec['desa']);
    } else {
      desaList.clear();
    }
    final tarifRaw = kec['wilayah'] != null
        ? kec['wilayah']['tarif_wilayah']
        : kec['tarif'] ?? 0;
    tarifWilayah.value = double.tryParse(tarifRaw.toString()) ?? 0.0;
  }

  void selectDesa(Map<String, dynamic> desa) {
    selectedDesa = desa;
  }

  void setAlamat(String alamat) {
    alamatLengkap.value = alamat;
  }

  // ======= DURASI & SUBTOTAL =======
  String durasiText(Map<String, dynamic> item) {
    final id = item['satuan_waktu_id'] ?? (item['tipe_sewa'] == 'jam' ? 2 : 3);

    if (id == 1) {
      final titik = item['jumlah_titik'] ?? 1;
      final jumlah = item['jumlah'] ?? 1;
      return '${titik * jumlah} titik';
    }

    final mulai = item['tanggalMulai'] as DateTime;
    final akhir = item['tanggalAkhir'] as DateTime;

    if (id == 2) {
      final mins = akhir.difference(mulai).inMinutes;
      final hours = (mins / 60).ceil();
      return '$hours jam';
    }

    final days = akhir.difference(mulai).inDays;
    return '${(days <= 0) ? 1 : days} hari';
  }

  double hitungSubtotal(Map<String, dynamic> item) {
    final tarif = double.tryParse(item['tarif'].toString()) ?? 0.0;
    final jumlah = (item['jumlah'] ?? 1);
    final id = item['satuan_waktu_id'] ?? (item['tipe_sewa'] == 'jam' ? 2 : 3);

    if (id == 1) {
      final titik = item['jumlah_titik'] ?? 1;
      return tarif * titik * jumlah;
    }

    final mulai = item['tanggalMulai'] as DateTime;
    final akhir = item['tanggalAkhir'] as DateTime;

    if (id == 2) {
      final hours = (akhir.difference(mulai).inMinutes / 60).ceil().clamp(
        1,
        9999,
      );
      return tarif * hours * jumlah;
    }

    final days = akhir.difference(mulai).inDays;
    final dur = (days <= 0) ? 1 : days;
    return tarif * dur * jumlah;
  }

  double getTotal() {
    double total = 0.0;
    for (var it in cartItems) {
      total += hitungSubtotal(it);
    }
    if (isDelivery.value && tarifWilayah.value > 0) {
      total += tarifWilayah.value;
    }
    return total;
  }

  // ======= TRANSAKSI =======
  Future<void> submitTransaksi() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    final idUser = prefs.getInt('id');

    if (token == null) {
      Get.snackbar('Error', 'Anda belum login.');
      return;
    }

    if (cartItems.isEmpty) {
      Get.snackbar('Error', 'Keranjang masih kosong.');
      return;
    }

    final url = Uri.parse('https://apprent.tigao.id/api/transaksi');

    // Normalisasi tanggal tiap item
    for (var it in cartItems) {
      final now = DateTime.now();

      // normalisasi satuan
      int satuan = it['satuan_waktu_id'];
      if (satuan == null) {
        if (it['tipe_sewa'] == 'jam') {
          satuan = 2; // jam
        } else if (it['tipe_sewa'] == 'titik') {
          satuan = 1;
        } else {
          satuan = 3; // hari
        }
      }

      // Tanggal mulai
      if (it['tanggalMulai'] == null) {
        it['tanggalMulai'] = now;
      } else if (it['tanggalMulai'] is String) {
        try {
          it['tanggalMulai'] = DateTime.parse(it['tanggalMulai']);
        } catch (_) {
          it['tanggalMulai'] = now;
        }
      }

      // Tanggal akhir
      if (it['tanggalAkhir'] == null) {
        if (satuan == 2) {
          it['tanggalAkhir'] = (it['tanggalMulai'] as DateTime).add(
            const Duration(hours: 1),
          );
        } else if (satuan == 3) {
          it['tanggalAkhir'] = (it['tanggalMulai'] as DateTime).add(
            const Duration(days: 1),
          );
        } else {
          it['tanggalAkhir'] = it['tanggalMulai'];
        }
      } else if (it['tanggalAkhir'] is String) {
        try {
          it['tanggalAkhir'] = DateTime.parse(it['tanggalAkhir']);
        } catch (_) {
          it['tanggalAkhir'] = it['tanggalMulai'];
        }
      }
    }

    final itemsPayload = cartItems.map((item) {
      final satuan = item['satuan_waktu_id'];

      final mulaiDt = item['tanggalMulai'] as DateTime;
      final akhirDt = item['tanggalAkhir'] as DateTime;

      final map = {
        'id_alat': item['id_alat'],
        'jumlah': item['jumlah'],
        'tarif': item['tarif'],
        'satuan_waktu_id': satuan,
        'tanggalMulai': mulaiDt.toIso8601String(),
        'tanggalAkhir': akhirDt.toIso8601String(),
      };

      if (satuan == 1) {
        map['jumlah_titik'] = item['jumlah_titik'] ?? 1;
      }

      return map;
    }).toList();

    final body = {
      'user_id_transaksi': idUser,
      'kecamatan_id_transaksi': selectedKecamatan?['id_kecamatan'],
      'desa_id_transaksi': selectedDesa?['id_desa'],
      'alamat_transaksi': alamatLengkap.value,
      'status_pengiriman_transaksi': isDelivery.value,
      'tarif_wilayah_transaksi': tarifWilayah.value,
      'items': itemsPayload,
    };

    print('SUBMIT PAYLOAD: ${json.encode(body)}');

    try {
      final resp = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(body),
      );

      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        if (data['success'] == true || data['status'] == true) {
          clearCart();
          Get.snackbar('Berhasil', 'Transaksi berhasil diajukan.');
        } else {
          Get.snackbar('Gagal', data['message'] ?? 'Gagal mengajukan.');
        }
      } else {
        Get.snackbar('Error', 'Gagal mengirim transaksi: ${resp.statusCode}');
        print("STATUS: ${resp.statusCode}");
        print("BODY: ${resp.body}");
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }

  // ======= CLEAR CART =======
  void clearCart() {
    cartItems.clear();
    isDelivery.value = false;
    selectedKecamatan = null;
    selectedDesa = null;
    alamatLengkap.value = '';
    tarifWilayah.value = 0.0;
  }
}
