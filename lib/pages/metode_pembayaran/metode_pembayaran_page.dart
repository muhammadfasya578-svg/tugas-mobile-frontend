import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import '../../routes/router.dart';

class MetodePembayaranPage extends StatefulWidget {
  const MetodePembayaranPage({super.key});

  @override
  State<MetodePembayaranPage> createState() => _MetodePembayaranPageState();
}

class _MetodePembayaranPageState extends State<MetodePembayaranPage> {
  @override
  void initState() {
    super.initState();
    context.read<MetodePembayaranBloc>().add(MetodePembayaranEventLoadList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Metode Pembayaran')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(Routes.metodePembayaranAdd),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<MetodePembayaranBloc, MetodePembayaranState>(
        buildWhen: (_, s) => s is! MetodePembayaranStateSaved,
        builder: (context, state) {
          if (state is MetodePembayaranStateLoadedList) {
            if (state.list.isEmpty) return const Center(child: Text('Belum ada data'));
            return ListView.builder(
              itemCount: state.list.length,
              itemBuilder: (context, i) {
                final item = state.list[i];
                return ListTile(
                  title: Text(item.namaMetode ?? ''),
                  subtitle: Text('${item.code} • ${item.namaBank ?? '-'} ${item.noRekening ?? ''}'),
                    onTap: () => context.pushNamed(
                      Routes.metodePembayaranDetail,
                      pathParameters: {'id': '${item.id}'},
                      extra: item,
                    ),
                );
              },
            );
          }
          if (state is MetodePembayaranStateError) {
            return Center(
              child: TextButton(
                onPressed: () => context.read<MetodePembayaranBloc>().add(MetodePembayaranEventLoadList()),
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
