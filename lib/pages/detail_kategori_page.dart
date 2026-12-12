import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/kategori_bloc.dart';

import '../models/kategori.dart';
import '../routes/router.dart';

class DetailKategoriPage extends StatefulWidget {
  final Kategori item;
  const DetailKategoriPage({super.key, required this.item});

  @override
  State<DetailKategoriPage> createState() => _DetailKategoriPageState();
}

class _DetailKategoriPageState extends State<DetailKategoriPage> {
  Widget _row(String label, Object? value) => ListTile(
        title: Text(label),
        subtitle: Text(value == null || '$value'.isEmpty ? '-' : '$value'),
      );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<KategoriBloc, KategoriState>(
      // kembali ke daftar kalau datanya sudah dihapus
      listener: (context, state) {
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
          item = state.list.firstWhere((o) => o.id == item.id, orElse: () => item);
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Detail Kategori'),
            actions: [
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
          body: ListView(children: [
            _row('Kode', item.code),
            _row('Nama kategori', item.namaKategori),
            _row('Deskripsi', item.deskripsi),
          ]),
        );
      },
    );
  }
}
