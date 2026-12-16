import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/kategori/kategori_bloc.dart';

import '../../models/kategori.dart';
import '../../routes/router.dart';

class DetailKategoriPage extends StatefulWidget {
  final Kategori item;
  const DetailKategoriPage({super.key, required this.item});

  @override
  State<DetailKategoriPage> createState() => _DetailKategoriPageState();
}

class _DetailKategoriPageState extends State<DetailKategoriPage> {
  Future<void> confirmDelete(int id) async {
    final bloc = context.read<KategoriBloc>();
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Hapus data ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yes == true) bloc.add(KategoriEventDelete(id));
  }

  Widget _row(String label, Object? value) => ListTile(
    title: Text(label),
    subtitle: Text(value == null || '$value'.isEmpty ? '-' : '$value'),
  );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<KategoriBloc, KategoriState>(
      // kembali ke daftar kalau datanya sudah dihapus
      listener: (context, state) {
        if (state is KategoriStateError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
        if (state is KategoriStateLoadedList &&
            !state.list.any((o) => o.id == widget.item.id) &&
            (ModalRoute.of(context)?.isCurrent ?? false)) {
          context.pop();
        }
      },
      buildWhen: (_, s) => s is KategoriStateLoadedList,
      builder: (context, state) {
        var item = widget.item;
        if (state is KategoriStateLoadedList) {
          item = state.list.firstWhere(
            (o) => o.id == item.id,
            orElse: () => item,
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Detail Kategori'),
            actions: [
              IconButton(
                onPressed: () => confirmDelete(item.id!),
                icon: Icon(Icons.delete),
              ),
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => context.pushNamed(
                  Routes.kategoriEdit,
                  pathParameters: {'id': '${item.id}'},
                  extra: item,
                ),
              ),
            ],
          ),
          body: ListView(
            children: [
              _row('Kode', item.code),
              _row('Nama kategori', item.namaKategori),
              _row('Deskripsi', item.deskripsi),
            ],
          ),
        );
      },
    );
  }
}
