import 'package:material_ui/material_ui.dart';

import '../routes/router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kasir Notes')),
      body: ListView(
        children: [
          ListTile(title: const Text('Kategori'), trailing: const Icon(Icons.chevron_right), onTap: () => context.pushNamed(Routes.kategori)),
          ListTile(title: const Text('Suplaer'), trailing: const Icon(Icons.chevron_right), onTap: () => context.pushNamed(Routes.suplaer)),
          ListTile(title: const Text('Produk'), trailing: const Icon(Icons.chevron_right), onTap: () => context.pushNamed(Routes.produk)),
          ListTile(title: const Text('Metode Pembayaran'), trailing: const Icon(Icons.chevron_right), onTap: () => context.pushNamed(Routes.metodePembayaran)),
          ListTile(title: const Text('Transaksi'), trailing: const Icon(Icons.chevron_right), onTap: () => context.pushNamed(Routes.transaksi)),
        ],
      ),
    );
  }
}
