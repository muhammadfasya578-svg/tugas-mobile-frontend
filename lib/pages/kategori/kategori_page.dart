import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/kategori/kategori_bloc.dart';
import '../../routes/router.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  @override
  void initState() {
    super.initState();
    context.read<KategoriBloc>().add(KategoriEventLoadList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kategori')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(Routes.kategoriAdd),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<KategoriBloc, KategoriState>(
        buildWhen: (_, s) => s is! KategoriStateSaved,
        builder: (context, state) {
          if (state is KategoriStateLoadedList) {
            if (state.list.isEmpty) return const Center(child: Text('Belum ada data'));
            return ListView.builder(
              itemCount: state.list.length,
              itemBuilder: (context, i) {
                final item = state.list[i];
                return ListTile(
                  title: Text(item.namaKategori ?? ''),
                  subtitle: Text(item.code ?? ''),
                    onTap: () => context.pushNamed(
                      Routes.kategoriDetail,
                      pathParameters: {'id': '${item.id}'},
                      extra: item,
                    ),
                );
              },
            );
          }
          if (state is KategoriStateError) {
            return Center(
              child: TextButton(
                onPressed: () => context.read<KategoriBloc>().add(KategoriEventLoadList()),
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
