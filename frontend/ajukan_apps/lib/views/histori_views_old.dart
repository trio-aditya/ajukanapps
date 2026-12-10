import 'package:app_rent/views/home_views.dart';
import 'package:flutter/material.dart';

class HistoriViews extends StatelessWidget {
  const HistoriViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Histori',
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
      body: const Center(
        child: Text(
          'Halaman Histori',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
