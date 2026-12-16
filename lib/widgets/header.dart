import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../routes/router.dart';

class Header extends StatelessWidget {
  final String currentRoute;

  const Header({super.key, this.currentRoute = Routes.home});

  String get _title => switch (currentRoute) {
        Routes.kategori => 'Kelola Data Kategori',
        Routes.suplaer => 'Kelola Data Suplaer',
        Routes.produk => 'Kelola Data Produk',
        Routes.metodePembayaran => 'Kelola Data Metode Pembayaran',
        Routes.pelanggan => 'Kelola Data Pelanggan',
        Routes.transaksi => 'Kelola Data Transaksi',
        _ => 'Dashboard Kasir',
      };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 24, 30, 8),
      child: SizedBox(
        width: double.infinity,
        child: Row(
          children: [
            if (context.isPhone) ...[
              IconButton(
                onPressed: () => Scaffold.of(context).openDrawer(),
                icon: const Icon(Icons.menu),
              ),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _title,
                    style: TextStyle(
                      fontSize: context.isPhone ? 24 : 32,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0F2A4A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Kasir Notes · Sistem Manajemen Kasir',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
