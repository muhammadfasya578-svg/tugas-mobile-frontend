import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/produk/produk_bloc.dart';
import '../../bloc/kategori/kategori_bloc.dart';
import '../../bloc/suplaer/suplaer_bloc.dart';
import '../../models/produk.dart';
import '../../routes/router.dart';

class DetailProdukPage extends StatefulWidget {
  final Produk item;
  const DetailProdukPage({super.key, required this.item});

  @override
  State<DetailProdukPage> createState() => _DetailProdukPageState();
}

class _DetailProdukPageState extends State<DetailProdukPage> {
  Future<void> confirmDelete(int id) async {
    final bloc = context.read<ProdukBloc>();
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
    if (yes == true) bloc.add(ProdukEventDelete(id));
  }
  @override
  void initState() {
    super.initState();
    context.read<KategoriBloc>().add(KategoriEventLoadList());
    context.read<SuplaerBloc>().add(SuplaerEventLoadList());
  }

  Widget _row(String label, Object? value) => ListTile(
        title: Text(label),
        subtitle: Text(value == null || '$value'.isEmpty ? '-' : '$value'),
      );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProdukBloc, ProdukState>(
      // kembali ke daftar kalau datanya sudah dihapus
      listener: (context, state) {
        if (state is ProdukStateError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
        if (state is ProdukStateLoadedList &&
            !state.list.any((o) => o.id == widget.item.id) &&
            (ModalRoute.of(context)?.isCurrent ?? false)) {
          context.pop();
        }
      },
      buildWhen: (_, s) => s is ProdukStateLoadedList,
      builder: (context, state) {
        var item = widget.item;
        if (state is ProdukStateLoadedList) {
          item = state.list.firstWhere((o) => o.id == item.id, orElse: () => item);
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Detail Produk'),
            actions: [
              IconButton(onPressed: () => confirmDelete(item.id!), icon: Icon(Icons.delete)),
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => context.pushNamed(
                  Routes.produkEdit,
                  pathParameters: {'id': '${item.id}'},
                  extra: item,
                ),
              ),
            ],
          ),
          body: ListView(children: [
            _row('Kode', item.code),
            _row('Nama produk', item.namaProduk),
            _row('Deskripsi', item.deskripsi),
            _row('Harga', item.harga),
            BlocBuilder<KategoriBloc, KategoriState>(
              builder: (context, s) {
                final found = s is KategoriStateLoadedList ? s.list.where((o) => o.id == item.kategoriId) : null;
                return _row('Kategori', found == null || found.isEmpty ? '-' : found.first.namaKategori);
              },
            ),
            BlocBuilder<SuplaerBloc, SuplaerState>(
              builder: (context, s) {
                final found = s is SuplaerStateLoadedList ? s.list.where((o) => o.id == item.suplaerId) : null;
                return _row('Suplaer', found == null || found.isEmpty ? '-' : found.first.namaSuplaer);
              },
            ),
          ]),
        );
      },
    );
  }
}
