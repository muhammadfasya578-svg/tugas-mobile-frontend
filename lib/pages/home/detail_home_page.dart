import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/transaksi/transaksi_bloc.dart';
import '../../bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import '../../bloc/produk/produk_bloc.dart';
import '../../models/transaksi.dart';
import 'package:go_router/go_router.dart';

class DetailTransaksiPage extends StatefulWidget {
  final Transaksi item;
  const DetailTransaksiPage({super.key, required this.item});

  @override
  State<DetailTransaksiPage> createState() => _DetailTransaksiPageState();
}

class _DetailTransaksiPageState extends State<DetailTransaksiPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProdukBloc>().add(ProdukEventLoadList());
    context.read<MetodePembayaranBloc>().add(MetodePembayaranEventLoadList());
  }

  Widget _row(String label, Object? value) => ListTile(
        title: Text(label),
        subtitle: Text(value == null || '$value'.isEmpty ? '-' : '$value'),
      );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransaksiBloc, TransaksiState>(
      // kembali ke daftar kalau datanya sudah dihapus
      listener: (context, state) {
        if (state is TransaksiStateLoadedList &&
            !state.list.any((o) => o.id == widget.item.id) &&
            (ModalRoute.of(context)?.isCurrent ?? false)) {
          context.pop();
        }
      },
      buildWhen: (_, s) => s is TransaksiStateLoadedList,
      builder: (context, state) {
        var item = widget.item;
        if (state is TransaksiStateLoadedList) {
          item = state.list.firstWhere((o) => o.id == item.id, orElse: () => item);
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Detail Transaksi'),
          ),
          body: ListView(children: [
            _row('Kode', item.code),
            BlocBuilder<ProdukBloc, ProdukState>(
              builder: (context, s) {
                final found = s is ProdukStateLoadedList ? s.list.where((o) => o.id == item.produkId) : null;
                return _row('Produk', found == null || found.isEmpty ? '-' : found.first.namaProduk);
              },
            ),
            BlocBuilder<MetodePembayaranBloc, MetodePembayaranState>(
              builder: (context, s) {
                final found = s is MetodePembayaranStateLoadedList ? s.list.where((o) => o.id == item.metodePembayaranId) : null;
                return _row('Pembayaran', found == null || found.isEmpty ? '-' : found.first.namaMetode);
              },
            ),
            _row('Jumlah', item.jumlah),
            _row('Uang dibayar', item.dibayar),
            _row('Catatan', item.catatan),
            _row('Total', item.totalHarga),
            _row('Kembalian', item.kembalian),
          ]),
        );
      },
    );
  }
}
