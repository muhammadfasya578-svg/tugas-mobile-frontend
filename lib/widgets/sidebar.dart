import 'package:material_ui/material_ui.dart';

import '../routes/router.dart';

class Sidebar extends StatelessWidget {
  final String currentRoute;
  final VoidCallback? onNavigate;

  const Sidebar({
    super.key,
    this.currentRoute = Routes.home,
    this.onNavigate,
  });

  Widget _menuItem({
    required BuildContext context,
    required String route,
    required String title,
    required IconData activeIcon,
    required IconData inactiveIcon,
  }) {
    final isActive = currentRoute == route;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap: () {
          onNavigate?.call();
          context.goNamed(route);
        },
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration: BoxDecoration(
            color: isActive ? const Color.fromARGB(255, 218, 230, 251) : Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            spacing: 14,
            children: [
              Icon(
                isActive ? activeIcon : inactiveIcon,
                color: isActive ? const Color(0xFF1746A2) : const Color.fromARGB(255, 79, 79, 79),
                size: 20,
              ),
              Expanded(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isActive ? const Color(0xFF1746A2) : const Color.fromARGB(255, 79, 79, 79),
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menus = [
      (Routes.home, 'Dashboard', Icons.dashboard, Icons.dashboard_outlined),
      (Routes.kategori, 'Kategori', Icons.category, Icons.category_outlined),
      (Routes.suplaer, 'Suplaer', Icons.local_shipping, Icons.local_shipping_outlined),
      (Routes.produk, 'Produk', Icons.inventory_2, Icons.inventory_2_outlined),
      (Routes.metodePembayaran, 'Metode Pembayaran', Icons.payment, Icons.payment_outlined),
      (Routes.pelanggan, 'Pelanggan', Icons.people, Icons.people_outlined),
      (Routes.transaksi, 'Transaksi', Icons.receipt_long, Icons.receipt_long_outlined),
    ];

    return SizedBox(
      width: 250,
      child: Material(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              InkWell(
                onTap: () {
                  onNavigate?.call();
                  context.goNamed(Routes.home);
                },
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    spacing: 15,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'lib/assets/images/logo.jpeg',
                          width: 40,
                        ),
                      ),
                      const Text(
                        'Kasir Takumi',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Divider(),
              const SizedBox(height: 6),
              for (final (route, title, activeIcon, inactiveIcon) in menus)
                _menuItem(
                  context: context,
                  route: route,
                  title: title,
                  activeIcon: activeIcon,
                  inactiveIcon: inactiveIcon,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
