import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/transaksi/transaksi_bloc.dart';
import '../../routes/router.dart';

class TransaksiPage extends StatefulWidget {
  const TransaksiPage({super.key});

  @override
  State<TransaksiPage> createState() => _TransaksiPageState();
}

class _TransaksiPageState extends State<TransaksiPage> {
  @override
  void initState() {
    super.initState();
    context.read<TransaksiBloc>().add(TransaksiEventLoadList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaksi')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(Routes.transaksiAdd),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<TransaksiBloc, TransaksiState>(
        buildWhen: (_, s) => s is! TransaksiStateSaved,
        builder: (context, state) {
          if (state is TransaksiStateLoadedList) {
            if (state.list.isEmpty) return const Center(child: Text('Belum ada data'));
            return ListView.builder(
              itemCount: state.list.length,
              itemBuilder: (context, i) {
                final item = state.list[i];
                return ListTile(
                  title: Text(item.code ?? ''),
                  subtitle: Text('${item.productName} x${item.jumlah} • total Rp${item.totalHarga} • kembali Rp${item.kembalian}'),
                  onTap: () => context.pushNamed(
                    Routes.transaksiDetail,
                    pathParameters: {'id': '${item.id}'},
                    extra: item,
                  ),
                );
              },
            );
          }
          if (state is TransaksiStateError) {
            return Center(
              child: TextButton(
                onPressed: () => context.read<TransaksiBloc>().add(TransaksiEventLoadList()),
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
