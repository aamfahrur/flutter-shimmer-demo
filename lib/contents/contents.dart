import 'package:flutter/material.dart';

/// Konten asli yang tampil setelah loading selesai. Data hanya dummy.

class ProfileContent extends StatelessWidget {
  const ProfileContent({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Text('AR', style: theme.textTheme.headlineMedium),
          ),
          const SizedBox(height: 16),
          Text('Aam Fahrur', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text('Flutter Developer', style: theme.textTheme.bodyMedium),
          const SizedBox(height: 20),
          Text(
            'Suka membuat aplikasi mobile yang cepat dan rapi. '
            'Sedang belajar animasi dan performa di Flutter.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 28),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _Stat(value: '128', label: 'Postingan'),
              _Stat(value: '4,2rb', label: 'Pengikut'),
              _Stat(value: '310', label: 'Mengikuti'),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(value, style: theme.textTheme.titleLarge),
        Text(label, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

class ListContent extends StatelessWidget {
  const ListContent({super.key});

  static const _names = [
    'Budi Santoso',
    'Citra Lestari',
    'Dewi Anggraini',
    'Eko Prasetyo',
    'Fitri Handayani',
    'Gilang Ramadhan',
    'Hana Putri',
    'Indra Wijaya',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _names.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, i) => Row(
        children: [
          CircleAvatar(radius: 24, child: Text(_names[i][0])),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_names[i], style: Theme.of(context).textTheme.titleMedium),
                Text(
                  'Pesan terakhir dari ${_names[i].split(' ').first}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CardContent extends StatelessWidget {
  const CardContent({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          for (final (title, color) in [
            ('Tips Flutter untuk Pemula', Colors.indigo),
            ('Mengenal State Management', Colors.teal),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      color: color.shade300,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Icon(Icons.image, size: 48, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Ringkasan singkat artikel yang membantu kamu memahami '
                    'konsepnya dengan cepat.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class ProductGridContent extends StatelessWidget {
  const ProductGridContent({super.key});

  static const _products = [
    ('Sepatu Lari', 'Rp 450.000', Colors.orange),
    ('Tas Ransel', 'Rp 320.000', Colors.blue),
    ('Jam Tangan', 'Rp 780.000', Colors.purple),
    ('Kacamata', 'Rp 210.000', Colors.green),
    ('Topi', 'Rp 95.000', Colors.red),
    ('Botol Minum', 'Rp 120.000', Colors.cyan),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.72,
      ),
      itemCount: _products.length,
      itemBuilder: (_, i) {
        final (name, price, color) = _products[i];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: color.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(
                    Icons.shopping_bag,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(name, style: theme.textTheme.titleSmall),
            Text(price, style: theme.textTheme.bodyMedium),
          ],
        );
      },
    );
  }
}
