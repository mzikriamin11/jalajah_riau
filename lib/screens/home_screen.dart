import 'package:flutter/material.dart';

import '../data/wilayah_data.dart';
import '../models/wilayah.dart';
import '../widgets/wilayah_card.dart';
import 'detail_screen.dart';

/// Layar utama yang menampilkan daftar 12 kabupaten/kota di Provinsi Riau.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Membuka layar detail untuk wilayah yang dipilih
  void _bukaDetail(BuildContext context, Wilayah wilayah) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => DetailScreen(wilayah: wilayah),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jelajah Riau'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: daftarWilayah.length,
        itemBuilder: (context, index) {
          final wilayah = daftarWilayah[index];
          return WilayahCard(
            wilayah: wilayah,
            onTap: () => _bukaDetail(context, wilayah),
          );
        },
      ),
    );
  }
}
