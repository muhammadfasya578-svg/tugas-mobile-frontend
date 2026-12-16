import 'package:flutter/material.dart';
import 'package:tugas_mobile/widgets/main_layout.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  static const _navy = Color(0xFF0F2A4A);
  static const _blue = Color(0xFF1746A2);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);
  static const _bg = Color(0xFFF5F7FB);

  final _produk = const [
    {'nama': 'Kopi Susu Gula Aren', 'sku': 'KS-001', 'kategori': 'Minuman', 'harga': 'Rp 18.000', 'stok': 120},
    {'nama': 'Es Teh Lemon', 'sku': 'ES-014', 'kategori': 'Minuman', 'harga': 'Rp 12.000', 'stok': 64},
    {'nama': 'Roti Bakar Cokelat', 'sku': 'RB-007', 'kategori': 'Makanan', 'harga': 'Rp 22.000', 'stok': 8},
    {'nama': 'Nasi Ayam Geprek', 'sku': 'NA-003', 'kategori': 'Makanan', 'harga': 'Rp 28.000', 'stok': 35},
    {'nama': 'Kentang Goreng', 'sku': 'KG-010', 'kategori': 'Snack', 'harga': 'Rp 15.000', 'stok': 5},
    {'nama': 'Matcha Latte', 'sku': 'ML-022', 'kategori': 'Minuman', 'harga': 'Rp 24.000', 'stok': 0},
    {'nama': 'Pisang Goreng Keju', 'sku': 'PG-005', 'kategori': 'Snack', 'harga': 'Rp 16.000', 'stok': 42},
  ];

  String _query = '';

  // Status dihitung dari stok: 0 = Habis, <= 10 = Menipis, selain itu Tersedia
  (String, Color) _status(int stok) {
    if (stok == 0) return ('Habis', const Color(0xFFB91C1C));
    if (stok <= 10) return ('Menipis', const Color(0xFF92400E));
    return ('Tersedia', const Color(0xFF4B5563));
  }

  @override
  Widget build(BuildContext context) {
    final data = _produk.where((p) {
      final q = _query.toLowerCase();
      return (p['nama'] as String).toLowerCase().contains(q) ||
          (p['sku'] as String).toLowerCase().contains(q);
    }).toList();

    return MainLayout(
      child: Container(
       
        width: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              
              _buildStats(),
              const SizedBox(height: 28),

              // Search + tombol tambah
              Row(
                children: [
                  SizedBox(
                    width: 350,
                    child: TextField(
                      onChanged: (v) => setState(() => _query = v),
                      decoration: InputDecoration(
                        hintText: 'Cari nama atau SKU',
                        filled: true,
                      
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 18,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _btnBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 20,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text(
                      '+ Tambah Produk',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              _buildTable(data),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- Kartu statistik ----------
  Widget _buildStats() {
    Widget divider() => const VerticalDivider(
          width: 1,
          thickness: 1,
          indent: 20,
          endIndent: 20,
          color: _line,
        );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Kartu biru dengan aksen kiri
            Expanded(
              flex: 2,
              child: Container(
                color: const Color(0xFFE8EFFD),
                child: Row(
                  children: [
                    Container(width: 4, color: _blue),
                    const Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Penjualan hari ini',
                                style: TextStyle(color: _blue)),
                            SizedBox(height: 6),
                            Text(
                              'Rp 4.820.000',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: _navy,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text('+12% dari kemarin',
                                style: TextStyle(color: _blue)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Expanded(
              flex: 1,
              child: _StatItem(
                title: 'Transaksi',
                value: '86',
                subtitle: '14 menunggu bayar',
              ),
            ),
            divider(),
            const Expanded(
              flex: 1,
              child: _StatItem(
                title: 'Produk aktif',
                value: '248',
                subtitle: '9 stok menipis',
              ),
            ),
            divider(),
            const Expanded(
              flex: 1,
              child: _StatItem(
                title: 'Pelanggan baru',
                value: '17',
                subtitle: 'minggu ini',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Tabel produk ----------
  Widget _buildTable(List<Map<String, Object>> data) {
    const headStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 13,
      color: _navy,
    );

    Widget cell(Widget child, int flex, {Alignment align = Alignment.centerLeft}) {
      return Expanded(
        flex: flex,
        child: Align(alignment: align, child: child),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // Di layar sempit tabel bisa digeser ke samping
        final width = constraints.maxWidth < 800 ? 800.0 : constraints.maxWidth;

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: width,
              child: Column(
                children: [
                  // Header tabel
                  Container(
                    color: const Color(0xFFF1F4F9),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 18,
                    ),
                    child: Row(
                      children: [
                        cell(const Text('Produk', style: headStyle), 4),
                        cell(const Text('SKU', style: headStyle), 2),
                        cell(const Text('Kategori', style: headStyle), 2),
                        cell(const Text('Harga', style: headStyle), 2,
                            align: Alignment.centerRight),
                        cell(const Text('Stok', style: headStyle), 1,
                            align: Alignment.centerRight),
                        cell(const Text('Status', style: headStyle), 2,
                            align: Alignment.center),
                        cell(const Text('Aksi', style: headStyle), 2,
                            align: Alignment.center),
                      ],
                    ),
                  ),

                  // Baris data
                  for (final p in data) ...[
                    Builder(builder: (_) {
                      final stok = p['stok'] as int;
                      final (label, color) = _status(stok);
                      final stokColor = stok > 10 ? _navy : color;

                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 26,
                          vertical: 22,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: _line)),
                        ),
                        child: Row(
                          children: [
                            cell(
                              Text(
                                p['nama'] as String,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _navy,
                                ),
                              ),
                              4,
                            ),
                            cell(
                              Text(p['sku'] as String,
                                  style: const TextStyle(color: Colors.black54)),
                              2,
                            ),
                            cell(Text(p['kategori'] as String), 2),
                            cell(Text(p['harga'] as String), 2,
                                align: Alignment.centerRight),
                            cell(
                              Text(
                                '$stok',
                                style: TextStyle(color: stokColor),
                              ),
                              1,
                              align: Alignment.centerRight,
                            ),
                            cell(
                              Text(label,
                                  style: TextStyle(color: color, fontSize: 13)),
                              2,
                              align: Alignment.center,
                            ),
                            cell(
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.edit_outlined),
                                    color: Colors.black54,
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.delete_outline),
                                    color: Colors.black54,
                                  ),
                                ],
                              ),
                              2,
                              align: Alignment.center,
                            ),
                          ],
                        ),
                      );
                    }),
                  ],

                  if (data.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(30),
                      child: Text('Produk tidak ditemukan'),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;

  const _StatItem({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F2A4A),
            ),
          ),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}