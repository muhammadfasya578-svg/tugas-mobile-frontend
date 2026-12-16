import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../routes/router.dart';
import 'header.dart';
import 'sidebar.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final String currentRoute;

  const MainLayout({
    super.key,
    required this.child,
    this.currentRoute = Routes.home,
  });

  @override
  Widget build(BuildContext context) {
    final isPhone = context.isPhone;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 232, 251),
      drawer: isPhone
          ? Drawer(
              child: SafeArea(
                child: Sidebar(
                  currentRoute: currentRoute,
                  onNavigate: () => Navigator.of(context).pop(),
                ),
              ),
            )
          : null,
      body: Row(
        children: [
          if (!isPhone) Sidebar(currentRoute: currentRoute),
          Expanded(
            child: Column(
              children: [
                Header(currentRoute: currentRoute),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
