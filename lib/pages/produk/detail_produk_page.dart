import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/kategori/kategori_bloc.dart';
import '../../bloc/produk/produk_bloc.dart';
import '../../bloc/suplaer/suplaer_bloc.dart';
import '../../models/produk.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class DetailProdukPage extends StatefulWidget {
  final Produk item;
  const DetailProdukPage({super.key, required this.item});

  @override
  State<DetailProdukPage> createState() => _DetailProdukPageState();
}

class _DetailProdukPageState extends State<DetailProdukPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);

  @override
  void initState() {
    super.initState();
    context.read<KategoriBloc>().add(KategoriEventLoadList());
    context.read<SuplaerBloc>().add(SuplaerEventLoadList());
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

  Future<void> _hapus(int id) async {
    final bloc = context.read<ProdukBloc>();
    final ya = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Hapus data ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(dialog, true), child: const Text('Hapus')),
        ],
      ),
    );
    if (ya == true) bloc.add(ProdukEventDelete(id));
  }

  Widget _baris(String label, Object? value) {
    final teks = value == null || '$value'.trim().isEmpty ? '-' : '$value'.trim();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: _line))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 3,
            child: Text(teks, style: const TextStyle(color: _navy, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final kategoriState = context.watch<KategoriBloc>().state;
    final suplaerState = context.watch<SuplaerBloc>().state;

    return MainLayout(
      currentRoute: Routes.produk,
      child: BlocConsumer<ProdukBloc, ProdukState>(
        listener: (context, state) {
          if (state is ProdukStateError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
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

          final kategoriName = kategoriState is KategoriStateLoadedList
              ? kategoriState.list.where((o) => o.id == item.kategoriId).firstOrNull?.namaKategori
              : item.kategoriName;
          final suplaerName = suplaerState is SuplaerStateLoadedList
              ? suplaerState.list.where((o) => o.id == item.suplaerId).firstOrNull?.namaSuplaer
              : item.suplaerName;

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
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
                                'Detail Produk',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _navy),
                              ),
                            ),
                            if (item.id != null)
                              IconButton(
                                onPressed: () => _hapus(item.id!),
                                icon: const Icon(Icons.delete_outline),
                                color: Colors.black54,
                              ),
                            IconButton(
                              onPressed: () => context.pushNamed(
                                Routes.produkEdit,
                                pathParameters: {'id': '${item.id}'},
                                extra: item,
                              ),
                              icon: const Icon(Icons.edit_outlined),
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                      _baris('Kode', item.code),
                      _baris('Nama produk', item.namaProduk),
                      _baris('Deskripsi', item.deskripsi),
                      _baris('Harga', _rp(item.harga)),
                      _baris('Kategori', kategoriName),
                      _baris('Suplaer', suplaerName),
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
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                              ),
                              child: const Text('Kembali'),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton.icon(
                              onPressed: () => context.pushNamed(
                                Routes.produkEdit,
                                pathParameters: {'id': '${item.id}'},
                                extra: item,
                              ),
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              label: const Text('Edit', style: TextStyle(fontWeight: FontWeight.bold)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _btnBlue,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                              ),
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
