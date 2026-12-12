import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/metode_pembayaran_bloc.dart';

import '../models/metode_pembayaran.dart';
import '../routes/router.dart';

class DetailMetodePembayaranPage extends StatefulWidget {
  final MetodePembayaran item;
  const DetailMetodePembayaranPage({super.key, required this.item});

  @override
  State<DetailMetodePembayaranPage> createState() => _DetailMetodePembayaranPageState();
}

class _DetailMetodePembayaranPageState extends State<DetailMetodePembayaranPage> {
  Widget _row(String label, Object? value) => ListTile(
        title: Text(label),
        subtitle: Text(value == null || '$value'.isEmpty ? '-' : '$value'),
      );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MetodePembayaranBloc, MetodePembayaranState>(
      // kembali ke daftar kalau datanya sudah dihapus
      listener: (context, state) {
        if (state is MetodePembayaranStateLoadedList &&
            !state.list.any((o) => o.id == widget.item.id) &&
            (ModalRoute.of(context)?.isCurrent ?? false)) {
          context.pop();
        }
      },
      buildWhen: (_, s) => s is MetodePembayaranStateLoadedList,
      builder: (context, state) {
        var item = widget.item;
        if (state is MetodePembayaranStateLoadedList) {
          item = state.list.firstWhere((o) => o.id == item.id, orElse: () => item);
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Detail Metode Pembayaran'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => context.pushNamed(
                  Routes.metodePembayaranEdit,
                  pathParameters: {'id': '${item.id}'},
                  extra: item,
                ),
              ),
            ],
          ),
          body: ListView(children: [
            _row('Kode', item.code),
            _row('Nama metode', item.namaMetode),
            _row('Nama bank', item.namaBank),
            _row('No rekening', item.noRekening),
          ]),
        );
      },
    );
  }
}
