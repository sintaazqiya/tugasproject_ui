import 'package:material_ui/material_ui.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Produk Makanan & Minuman',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent.shade700),
      ),
      home: const MyHomePage(title: 'Produk'),
    );
  }
}

class _ProdukKeranjang {
  final String nama;
  final int harga;
  final String imageUrl;
  int jumlah;

  _ProdukKeranjang({
    required this.nama,
    required this.harga,
    required this.imageUrl,
    this.jumlah = 0,
  });
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<_ProdukKeranjang> _items = [
    _ProdukKeranjang(
      nama: 'Kopi Susu Gula Aren',
      harga: 18000,
      imageUrl:
      'https://images.unsplash.com/photo-1517701604599-bb29b565090c?w=200',
      jumlah: 1,
    ),
    _ProdukKeranjang(
      nama: 'Roti Bakar Cokelat',
      harga: 15000,
      imageUrl:
      'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=200',
      jumlah: 0,
    ),
    _ProdukKeranjang(
      nama: 'Air Mineral Botol',
      harga: 5000,
      imageUrl:
      'https://images.unsplash.com/photo-1548839140-29a749e1cf4d?w=200',
      jumlah: 0,
    ),
  ];

  String _statusPesan = 'Tekan + / - untuk mengatur jumlah item.';

  int get _totalItem => _items.fold(0, (sum, item) => sum + item.jumlah);

  int get _totalHarga =>
      _items.fold(0, (sum, item) => sum + (item.harga * item.jumlah));

  void _ubahJumlah(int index, int delta) {
    setState(() {
      final item = _items[index];
      final nextJumlah = item.jumlah + delta;
      if (nextJumlah < 0) return;

      item.jumlah = nextJumlah;
      _statusPesan = delta > 0
          ? 'Menambah ${item.nama} (qty: ${item.jumlah})'
          : 'Mengurangi ${item.nama} (qty: ${item.jumlah})';
    });
  }

  void _tambahCepatPertama() {
    setState(() {
      _items.first.jumlah++;
      _statusPesan =
      'Tambah cepat ${_items.first.nama} (qty: ${_items.first.jumlah})';
    });
  }

  void _resetKeranjang() {
    setState(() {
      for (final item in _items) {
        item.jumlah = 0;
      }
      _statusPesan = 'Keranjang telah dikosongkan.';
    });
  }

  void _checkout() {
    setState(() {
      if (_totalItem == 0) {
        _statusPesan = 'Keranjang masih kosong, pilih minimal 1 item.';
      } else {
        _statusPesan =
        'Pesanan diproses: $_totalItem item, total Rp $_totalHarga.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
            onPressed: _resetKeranjang,
            tooltip: 'Reset Keranjang',
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.shopping_cart,
                    color: colorScheme.primary,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Total Item: $_totalItem',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    'Rp $_totalHarga',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: _items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: colorScheme.outlineVariant),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Image.network(
                            item.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.image_not_supported_outlined,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.nama,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Rp ${item.harga}',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => _ubahJumlah(index, -1),
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text(
                              '${item.jumlah}',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              onPressed: () => _ubahJumlah(index, 1),
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _statusPesan,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _checkout,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Checkout'),
            ),
          ],
        ),
      ),

    );
  }
}
