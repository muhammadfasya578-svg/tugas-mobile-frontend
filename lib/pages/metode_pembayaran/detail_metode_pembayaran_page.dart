import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import '../../models/metode_pembayaran.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class DetailMetodePembayaranPage extends StatefulWidget {
  final MetodePembayaran item;
  const DetailMetodePembayaranPage({super.key, required this.item});

  @override
  State<DetailMetodePembayaranPage> createState() => _DetailMetodePembayaranPageState();
}

class _DetailMetodePembayaranPageState extends State<DetailMetodePembayaranPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);

  Future<void> _hapus(int id) async {
    final bloc = context.read<MetodePembayaranBloc>();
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
    if (ya == true) bloc.add(MetodePembayaranEventDelete(id));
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
    return MainLayout(
      currentRoute: Routes.metodePembayaran,
      child: BlocConsumer<MetodePembayaranBloc, MetodePembayaranState>(
        listener: (context, state) {
          if (state is MetodePembayaranStateError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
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
                                'Detail Metode Pembayaran',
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
                                Routes.metodePembayaranEdit,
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
                      _baris('Nama metode', item.namaMetode),
                      _baris('Nama bank', item.namaBank),
                      _baris('No rekening', item.noRekening),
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
                                Routes.metodePembayaranEdit,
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
