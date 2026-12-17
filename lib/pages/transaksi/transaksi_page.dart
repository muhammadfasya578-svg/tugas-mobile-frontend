import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/transaksi/transaksi_bloc.dart';
import '../../models/transaksi.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class TransaksiPage extends StatefulWidget {
  const TransaksiPage({super.key});

  @override
  State<TransaksiPage> createState() => _TransaksiPageState();
}

class _TransaksiPageState extends State<TransaksiPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);

  String _query = '';

  @override
  void initState() {
    super.initState();
    context.read<TransaksiBloc>().add(TransaksiEventLoadList());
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

  Widget _cell(Widget child, int flex, {Alignment align = Alignment.centerLeft}) {
    return Expanded(flex: flex, child: Align(alignment: align, child: child));
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: Routes.transaksi,
      child: BlocBuilder<TransaksiBloc, TransaksiState>(
        buildWhen: (_, s) => s is! TransaksiStateSaved,
        builder: (context, state) {
          final q = _query.trim().toLowerCase();
          final list = state is TransaksiStateLoadedList
              ? state.list.where((item) {
                  if (q.isEmpty) return true;
                  return (item.code ?? '').toLowerCase().contains(q) ||
                      (item.productName ?? '').toLowerCase().contains(q);
                }).toList()
              : <Transaksi>[];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final searchWidth = constraints.maxWidth < 520 ? constraints.maxWidth : 350.0;
                    return SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SizedBox(
                            width: searchWidth,
                            child: TextField(
                              onChanged: (v) => setState(() => _query = v),
                              decoration: InputDecoration(
                                hintText: 'Cari kode atau nama produk',
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => context.pushNamed(Routes.transaksiAdd),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _btnBlue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                            ),
                            child: const Text('+ Tambah Transaksi', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                if (state is TransaksiStateLoading || state is TransaksiStateInitial)
                  const Center(child: Padding(padding: EdgeInsets.all(48), child: CircularProgressIndicator()))
                else if (state is TransaksiStateError)
                  Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Center(
                        child: TextButton(
                          onPressed: () => context.read<TransaksiBloc>().add(TransaksiEventLoadList()),
                          child: Text('${state.message}\nKetuk untuk coba lagi', textAlign: TextAlign.center),
                        ),
                      ),
                    ),
                  )
                else
                  _buildTable(list, q),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTable(List<Transaksi> list, String q) {
    const headStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: _navy);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth < 800 ? 800.0 : constraints.maxWidth;
        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: width,
              child: Column(
                children: [
                  Container(
                    color: const Color(0xFFF1F4F9),
                    padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
                    child: Row(
                      children: [
                        _cell(const Text('Kode', style: headStyle), 3),
                        _cell(const Text('Pelanggan', style: headStyle),3),
                        _cell(const Text('Produk', style: headStyle), 3),
                        _cell(const Text('Jumlah', style: headStyle), 1, align: Alignment.centerRight),
                        _cell(const Text('Total', style: headStyle), 2, align: Alignment.centerRight),
                        _cell(const Text('Dibayar', style: headStyle), 2, align: Alignment.centerRight),
                        _cell(const Text('Kembalian', style: headStyle), 2, align: Alignment.centerRight),
                        _cell(const Text('Aksi', style: headStyle), 1, align: Alignment.center),
                      ],
                    ),
                  ),
                  for (final item in list)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 8),
                      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: _line))),
                      child: Row(
                        children: [
                          _cell(
                            Text(
                              item.code ?? '-',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: _navy),
                            ),
                            3,
                          ),
                          _cell(Text(item.pelangganName ?? '-'), 3),
                          _cell(Text(item.productName ?? '-'), 3),
                          _cell(Text('${item.jumlah ?? 0}'), 1, align: Alignment.centerRight),
                          _cell(Text(_rp(item.totalHarga)), 2, align: Alignment.centerRight),
                          _cell(Text(_rp(item.dibayar)), 2, align: Alignment.centerRight),
                          _cell(Text(_rp(item.kembalian)), 2, align: Alignment.centerRight),
                          _cell(
                            IconButton(
                              onPressed: () => context.pushNamed(
                                Routes.transaksiDetail,
                                pathParameters: {'id': '${item.id}'},
                                extra: item,
                              ),
                              tooltip: 'Detail',
                              icon: const Icon(Icons.visibility_outlined, size: 19),
                              color: Colors.black54,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                            ),
                            1,
                            align: Alignment.center,
                          ),
                        ],
                      ),
                    ),
                  if (list.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(30),
                      child: Text(
                        q.isEmpty ? 'Belum ada data transaksi' : 'Transaksi tidak ditemukan',
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
