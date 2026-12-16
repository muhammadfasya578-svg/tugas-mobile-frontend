import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/produk/produk_bloc.dart';
import '../../routes/router.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProdukBloc>().add(ProdukEventLoadList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produk')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(Routes.produkAdd),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<ProdukBloc, ProdukState>(
        buildWhen: (_, s) => s is! ProdukStateSaved,
        builder: (context, state) {
          if (state is ProdukStateLoadedList) {
            if (state.list.isEmpty) return const Center(child: Text('Belum ada data'));
            return ListView.builder(
              itemCount: state.list.length,
              itemBuilder: (context, i) {
                final item = state.list[i];
                return ListTile(
                  title: Text(item.namaProduk ?? ''),
                  subtitle: Text('Rp${item.harga}'),
                    onTap: () => context.pushNamed(
                      Routes.produkDetail,
                      pathParameters: {'id': '${item.id}'},
                      extra: item,
                    ),
                );
              },
            );
          }
          if (state is ProdukStateError) {
            return Center(
              child: TextButton(
                onPressed: () => context.read<ProdukBloc>().add(ProdukEventLoadList()),
                child: Text('${state.message}\nKetuk untuk coba lagi', textAlign: TextAlign.center),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
