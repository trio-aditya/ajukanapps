import 'package:flutter/material.dart';
import 'package:fieldtrack/models/hasil_permintaan_model.dart';
import 'package:fieldtrack/services/hasil_permintaan_service.dart';

class HasilPermintaanController extends ChangeNotifier {
  late HasilPermintaanService _service;
  List<HasilPermintaanModel> _roles = [];
  bool _isLoading = false;
  final String token;

  //Dashboard
  int totalSemua = 0;
  int totalApproval = 0;
  int totalRevisi = 0;
  int totalReject = 0;
  int totalPending = 0;

  HasilPermintaanController({required this.token}) {
    _service = HasilPermintaanService(token);
  }

  List<HasilPermintaanModel> get roles => _roles;
  bool get isLoading => _isLoading;

  Future<void> fetchRoles() async {
    _isLoading = true;
    notifyListeners();

    try {
      _roles = await _service.getRoles();
    } catch (e) {
      debugPrint('Error fetching roles: $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}
