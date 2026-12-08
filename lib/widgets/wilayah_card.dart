import 'package:flutter/material.dart';

import '../models/wilayah.dart';

/// Kartu yang menampilkan ringkasan satu kabupaten/kota dalam ListTile.
class WilayahCard extends StatelessWidget {
  const WilayahCard({
    super.key,
    required this.wilayah,
    required this.onTap,
  });

  // Data wilayah yang ditampilkan
  final Wilayah wilayah;

  // Aksi saat kartu ditekan
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.onPrimaryContainer,
          child: Icon(wilayah.ikon),
        ),
        title: Text(wilayah.nama),
        subtitle: Text('Ibu kota: ${wilayah.ibuKota}'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
