import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'views/login_views.dart';

class SessionTimeout {
  static const Duration timeoutDuration = Duration(minutes: 5);

  static Timer? _timer;
  static DateTime? _lastActivity;
  static DateTime? _pausedAt;

  static GlobalKey<NavigatorState>? navigatorKey;

  static void initialize(GlobalKey<NavigatorState> key) {
    navigatorKey = key;
  }

  /// Dipanggil setelah user berhasil login
  static Future<void> start() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null || token.isEmpty) {
      return;
    }

    _lastActivity = DateTime.now();

    _startTimer();
  }

  /// Reset timer setiap user melakukan aktivitas
  static Future<void> resetTimer() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    // Belum login
    if (token == null || token.isEmpty) {
      return;
    }

    _lastActivity = DateTime.now();

    _startTimer();
  }

  static void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 10), (_) {
      _checkTimeout();
    });
  }

  static Future<void> _checkTimeout() async {
    if (_lastActivity == null) return;

    final difference = DateTime.now().difference(_lastActivity!);

    if (difference >= timeoutDuration) {
      await logout();
    }
  }

  /// Dipanggil ketika aplikasi masuk background
  static void onPaused() {
    _pausedAt = DateTime.now();
  }

  /// Dipanggil ketika aplikasi kembali aktif
  static Future<void> onResumed() async {
    if (_pausedAt == null) return;

    final difference = DateTime.now().difference(_pausedAt!);

    _pausedAt = null;

    if (difference >= timeoutDuration) {
      await logout();
    } else {
      await resetTimer();
    }
  }

  static Future<void> logout() async {
    _timer?.cancel();
    _timer = null;

    _lastActivity = null;
    _pausedAt = null;

    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('token');
    await prefs.remove('id');
    await prefs.remove('name');
    await prefs.remove('email');
    await prefs.remove('username');
    await prefs.remove('foto');
    await prefs.remove('nomor_telepon');
    await prefs.remove('role_id');

    final context = navigatorKey?.currentContext;

    if (context == null) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginViews()),
      (route) => false,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Sesi Anda telah berakhir karena tidak ada aktivitas selama 5 menit.',
        ),
      ),
    );
  }

  static void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
