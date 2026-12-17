import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tugas_mobile/bloc/pelanggan/pelanggan_bloc.dart';
import 'package:tugas_mobile/models/pelanggan.dart';

import '../../bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import '../../bloc/produk/produk_bloc.dart';
import '../../bloc/transaksi/transaksi_bloc.dart';
import '../../models/transaksi.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class DetailTransaksiPage extends StatefulWidget {
  final Transaksi item;
  const DetailTransaksiPage({super.key, required this.item});

  @override
  State<DetailTransaksiPage> createState() => _DetailTransaksiPageState();
}

class _DetailTransaksiPageState extends State<DetailTransaksiPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _line = Color(0xFFE5E7EB);

  @override
  void initState() {
    super.initState();
    context.read<ProdukBloc>().add(ProdukEventLoadList());
    context.read<MetodePembayaranBloc>().add(MetodePembayaranEventLoadList());
  }

  String _rp(num? amount) {
    final value = (amount ?? 0).round();
    final sign = value < 0 ? '-' : '';
    final digits = value.abs().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
      buffer.write(digits[i]);
    }
    return '${sign}Rp $buffer';
  }

  Widget _baris(String label, Object? value) {
    final teks = value == null || '$value'.trim().isEmpty
        ? '-'
        : '$value'.trim();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _line)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 3,
            child: Text(
              teks,
              style: const TextStyle(color: _navy, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pelangganState = context.watch<PelangganBloc>().state;
    final produkState = context.watch<ProdukBloc>().state;
    final metodeState = context.watch<MetodePembayaranBloc>().state;

    return MainLayout(
      currentRoute: Routes.transaksi,
      child: BlocConsumer<TransaksiBloc, TransaksiState>(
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
            item = state.list.firstWhere(
              (o) => o.id == item.id,
              orElse: () => item,
            );
          }
          final pelangganName = pelangganState is PelangganStateLoadedList
              ? pelangganState.list
                    .where((o) => o.id == item.pelangganId)
                    .firstOrNull
                    ?.namaPelanggan
              : item.pelangganName;
          final hargaProduk = produkState is ProdukStateLoadedList
              ? produkState.list
                    .where((o) => o.id == item.produkId)
                    .firstOrNull
                    ?.harga
              : item.hargaProduk;
          final produkName = produkState is ProdukStateLoadedList
              ? produkState.list
                    .where((o) => o.id == item.produkId)
                    .firstOrNull
                    ?.namaProduk
              : item.productName;
          final metodeName = metodeState is MetodePembayaranStateLoadedList
              ? metodeState.list
                    .where((o) => o.id == item.metodePembayaranId)
                    .firstOrNull
                    ?.namaMetode
              : null;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        color: const Color(0xFFF1F4F9),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => context.pop(),
                              icon: const Icon(Icons.arrow_back),
                              color: _navy,
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Detail Transaksi',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: _navy,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _baris('Kode', item.code),
                      _baris('pelanggan', pelangganName),
                      _baris('Produk', produkName),
                      _baris('Harga satuan produk', _rp(hargaProduk)),
                      _baris('Pembayaran', metodeName),
                      _baris('Jumlah', item.jumlah),
                      _baris('Uang dibayar', _rp(item.dibayar)),
                      _baris('Catatan', item.catatan),
                      _baris('Total', _rp(item.totalHarga)),
                      _baris('Kembalian', _rp(item.kembalian)),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            OutlinedButton(
                              onPressed: () => context.pop(),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: _navy,
                                side: const BorderSide(color: _line),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              child: const Text('Kembali'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
