import 'package:flutter/material.dart';

/// Model data untuk satu kabupaten atau kota di Provinsi Riau.
class Wilayah {
  const Wilayah({
    required this.nama,
    required this.ibuKota,
    required this.luas,
    required this.jumlahKecamatan,
    required this.ikon,
  });

  // Nama resmi kabupaten atau kota
  final String nama;

  // Nama ibu kota wilayah
  final String ibuKota;

  // Luas wilayah berdasarkan data BPS Provinsi Riau
  final String luas;

  // Jumlah kecamatan berdasarkan data BPS Provinsi Riau
  final int jumlahKecamatan;

  // Ikon representatif wilayah
  final IconData ikon;
}
