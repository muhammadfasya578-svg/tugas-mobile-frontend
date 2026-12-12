import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'bloc/kategori_bloc.dart';
import 'bloc/metode_pembayaran_bloc.dart';
import 'bloc/produk_bloc.dart';
import 'bloc/suplaer_bloc.dart';
import 'bloc/transaksi_bloc.dart';
import 'routes/router.dart';

void main() => runApp(const MyApp());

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
        BlocProvider(create: (_) => TransaksiBloc()),
      ],
      child: MaterialApp.router(title: 'Kasir Notes', routerConfig: router,debugShowCheckedModeBanner: false,),
    );
  }
}
