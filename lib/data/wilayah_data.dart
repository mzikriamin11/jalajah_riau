import 'package:flutter/material.dart';

import '../models/wilayah.dart';

/// Daftar statis 12 kabupaten/kota di Provinsi Riau (luas & kecamatan: BPS Provinsi Riau).
const List<Wilayah> daftarWilayah = [
  Wilayah(
    nama: 'Kabupaten Bengkalis',
    ibuKota: 'Bengkalis',
    luas: '8.604,18 km²',
    jumlahKecamatan: 11,
    ikon: Icons.directions_boat,
  ),
  Wilayah(
    nama: 'Kabupaten Indragiri Hilir',
    ibuKota: 'Tembilahan',
    luas: '13.518,47 km²',
    jumlahKecamatan: 20,
    ikon: Icons.waves,
  ),
  Wilayah(
    nama: 'Kabupaten Indragiri Hulu',
    ibuKota: 'Rengat',
    luas: '7.871,85 km²',
    jumlahKecamatan: 14,
    ikon: Icons.park,
  ),
  Wilayah(
    nama: 'Kabupaten Kampar',
    ibuKota: 'Bangkinang',
    luas: '10.352,80 km²',
    jumlahKecamatan: 21,
    ikon: Icons.landscape,
  ),
  Wilayah(
    nama: 'Kabupaten Kepulauan Meranti',
    ibuKota: 'Selatpanjang',
    luas: '3.609,40 km²',
    jumlahKecamatan: 9,
    ikon: Icons.anchor,
  ),
  Wilayah(
    nama: 'Kabupaten Kuantan Singingi',
    ibuKota: 'Teluk Kuantan',
    luas: '5.457,86 km²',
    jumlahKecamatan: 15,
    ikon: Icons.kayaking,
  ),
  Wilayah(
    nama: 'Kabupaten Pelalawan',
    ibuKota: 'Pangkalan Kerinci',
    luas: '13.256,10 km²',
    jumlahKecamatan: 12,
    ikon: Icons.forest,
  ),
  Wilayah(
    nama: 'Kabupaten Rokan Hilir',
    ibuKota: 'Bagansiapiapi',
    luas: '9.068,61 km²',
    jumlahKecamatan: 18,
    ikon: Icons.sailing,
  ),
  Wilayah(
    nama: 'Kabupaten Rokan Hulu',
    ibuKota: 'Pasir Pengaraian',
    luas: '7.658,15 km²',
    jumlahKecamatan: 16,
    ikon: Icons.terrain,
  ),
  Wilayah(
    nama: 'Kabupaten Siak',
    ibuKota: 'Siak Sri Indrapura',
    luas: '7.803,57 km²',
    jumlahKecamatan: 14,
    ikon: Icons.account_balance,
  ),
  Wilayah(
    nama: 'Kota Dumai',
    ibuKota: 'Dumai',
    luas: '2.061,46 km²',
    jumlahKecamatan: 7,
    ikon: Icons.apartment,
  ),
  Wilayah(
    nama: 'Kota Pekanbaru',
    ibuKota: 'Pekanbaru',
    luas: '638,33 km²',
    jumlahKecamatan: 15,
    ikon: Icons.location_city,
  ),
];
