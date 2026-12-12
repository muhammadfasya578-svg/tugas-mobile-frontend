import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/suplaer_bloc.dart';

import '../models/suplaer.dart';
import '../routes/router.dart';

class DetailSuplaerPage extends StatefulWidget {
  final Suplaer item;
  const DetailSuplaerPage({super.key, required this.item});

  @override
  State<DetailSuplaerPage> createState() => _DetailSuplaerPageState();
}

class _DetailSuplaerPageState extends State<DetailSuplaerPage> {
  Widget _row(String label, Object? value) => ListTile(
        title: Text(label),
        subtitle: Text(value == null || '$value'.isEmpty ? '-' : '$value'),
      );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SuplaerBloc, SuplaerState>(
      // kembali ke daftar kalau datanya sudah dihapus
      listener: (context, state) {
        if (state is SuplaerStateLoadedList &&
            !state.list.any((o) => o.id == widget.item.id) &&
            (ModalRoute.of(context)?.isCurrent ?? false)) {
          context.pop();
        }
      },
      buildWhen: (_, s) => s is SuplaerStateLoadedList,
      builder: (context, state) {
        var item = widget.item;
        if (state is SuplaerStateLoadedList) {
          item = state.list.firstWhere((o) => o.id == item.id, orElse: () => item);
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Detail Suplaer'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => context.pushNamed(
                  Routes.suplaerEdit,
                  pathParameters: {'id': '${item.id}'},
                  extra: item,
                ),
              ),
            ],
          ),
          body: ListView(children: [
            _row('Kode', item.code),
            _row('Nama suplaer', item.namaSuplaer),
            _row('No HP', item.noHp),
            _row('Email', item.email),
            _row('Alamat', item.alamat),
          ]),
        );
      },
    );
  }
}
