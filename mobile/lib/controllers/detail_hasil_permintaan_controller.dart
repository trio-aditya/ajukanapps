import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:convert';
import 'package:fieldtrack/models/detail_hasil_permintaan_model.dart';
import 'package:fieldtrack/services/detail_hasil_permintaan_service.dart';
import 'package:http/http.dart' as http;

class DetailHasilPermintaanController extends ChangeNotifier {
  late DetailHasilPermintaanService _service;
  List<DetailHasilPermintaanModel> _roles = [];
  bool _isLoading = false;
  final String token;

  DetailHasilPermintaanController({required this.token}) {
    _service = DetailHasilPermintaanService(token);
  }

  List<DetailHasilPermintaanModel> get roles => _roles;
  bool get isLoading => _isLoading;

  Future<void> fetchRoles(int idHasilPermintaan) async {
    _isLoading = true;
    notifyListeners();

    try {
      _roles = await _service.getRoles(idHasilPermintaan);
    } catch (e) {
      debugPrint('Error fetching roles: $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}
