import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:material_ui/material_ui.dart';

import 'bloc/kategori/kategori_bloc.dart';
import 'bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import 'bloc/pelanggan/pelanggan_bloc.dart';
import 'bloc/produk/produk_bloc.dart';
import 'bloc/suplaer/suplaer_bloc.dart';
import 'bloc/transaksi/transaksi_bloc.dart';
import 'routes/router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: 'app.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => KategoriBloc()),
        BlocProvider(create: (_) => SuplaerBloc()),
        BlocProvider(create: (_) => ProdukBloc()),
        BlocProvider(create: (_) => MetodePembayaranBloc()),
        BlocProvider(create: (_) => PelangganBloc()),
        BlocProvider(create: (_) => TransaksiBloc()),
      ],
      child: MaterialApp.router(
        title: 'Kasir Notes',
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}