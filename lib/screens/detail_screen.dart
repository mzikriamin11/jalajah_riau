import 'package:flutter/material.dart';

import '../models/wilayah.dart';

/// Layar detail yang menampilkan informasi lengkap satu kabupaten/kota di Riau.
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.wilayah});

  // Data wilayah yang diterima dari layar daftar
  final Wilayah wilayah;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Status favorit lokal untuk wilayah ini
  bool _isFavorit = false;

  // Kartu berisi informasi ibu kota, luas, jumlah kecamatan, dan switch favorit
  Widget _bangunInfoWilayah(BuildContext context) {
    final wilayah = widget.wilayah;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: const Text('Ibu kota'),
                subtitle: Text(wilayah.ibuKota),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.square_foot_outlined),
                title: const Text('Luas wilayah'),
                subtitle: Text(wilayah.luas),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.grid_view_outlined),
                title: const Text('Jumlah kecamatan'),
                subtitle: Text('${wilayah.jumlahKecamatan} kecamatan'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: SwitchListTile(
            title: const Text('Tandai favorit'),
            secondary: Icon(
              _isFavorit ? Icons.favorite : Icons.favorite_border,
            ),
            value: _isFavorit,
            onChanged: (nilai) {
              setState(() {
                _isFavorit = nilai;
              });
            },
          ),
        ),
      ],
    );
  }

  // Panel ikon representatif wilayah
  Widget _bangunPanelIkon(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.wilayah.ikon,
              size: 72,
              color: colorScheme.onPrimaryContainer,
            ),
            const SizedBox(height: 12),
            Text(
              widget.wilayah.nama,
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.wilayah.nama),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final infoWidget = _bangunInfoWilayah(context);
            final ikonWidget = _bangunPanelIkon(context);

            // Tata letak satu kolom untuk lebar < 600 px
            if (constraints.maxWidth < 600) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ikonWidget,
                    const SizedBox(height: 16),
                    infoWidget,
                  ],
                ),
              );
            }

            // Tata letak dua kolom untuk lebar >= 600 px
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: infoWidget,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SingleChildScrollView(
                      child: ikonWidget,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
