import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/kategori/kategori_bloc.dart';
import '../../models/kategori.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);

  String _query = '';

  @override
  void initState() {
    super.initState();
    context.read<KategoriBloc>().add(KategoriEventLoadList());
  }

  Future<void> _hapus(Kategori item) async {
    if (item.id == null) return;
    final bloc = context.read<KategoriBloc>();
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
    if (ya == true) bloc.add(KategoriEventDelete(item.id!));
  }

  Widget _cell(Widget child, int flex, {Alignment align = Alignment.centerLeft}) {
    return Expanded(flex: flex, child: Align(alignment: align, child: child));
  }

  Widget _aksiIcon(IconData icon, String tooltip, VoidCallback onTap) {
    return IconButton(
      onPressed: onTap,
      tooltip: tooltip,
      icon: Icon(icon, size: 19),
      color: Colors.black54,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: Routes.kategori,
      child: BlocConsumer<KategoriBloc, KategoriState>(
        listener: (context, state) {
          if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
          if (state is KategoriStateError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        buildWhen: (_, s) => s is! KategoriStateSaved,
        builder: (context, state) {
          final q = _query.trim().toLowerCase();
          final list = state is KategoriStateLoadedList
              ? state.list.where((item) {
                  if (q.isEmpty) return true;
                  return (item.namaKategori ?? '').toLowerCase().contains(q) ||
                      (item.code ?? '').toLowerCase().contains(q);
                }).toList()
              : <Kategori>[];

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
                                hintText: 'Cari kategori atau kode',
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
                            onPressed: () => context.pushNamed(Routes.kategoriAdd),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _btnBlue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                            ),
                            child: const Text('+ Tambah Kategori', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                if (state is KategoriStateLoading || state is KategoriStateInitial)
                  const Center(child: Padding(padding: EdgeInsets.all(48), child: CircularProgressIndicator()))
                else if (state is KategoriStateError)
                  Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Center(
                        child: TextButton(
                          onPressed: () => context.read<KategoriBloc>().add(KategoriEventLoadList()),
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

  Widget _buildTable(List<Kategori> list, String q) {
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
                        _cell(const Text('Kategori', style: headStyle), 3),
                        _cell(const Text('Kode', style: headStyle), 2),
                        _cell(const Text('Deskripsi', style: headStyle), 4),
                        _cell(const Text('Aksi', style: headStyle), 2, align: Alignment.center),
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
                              item.namaKategori ?? '-',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: _navy),
                            ),
                            3,
                          ),
                          _cell(Text(item.code ?? '-', style: const TextStyle(color: Colors.black54)), 2),
                          _cell(
                            Text(
                              (item.deskripsi ?? '').isEmpty ? '-' : item.deskripsi!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            4,
                          ),
                          _cell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _aksiIcon(
                                  Icons.visibility_outlined,
                                  'Detail',
                                  () => context.pushNamed(
                                    Routes.kategoriDetail,
                                    pathParameters: {'id': '${item.id}'},
                                    extra: item,
                                  ),
                                ),
                                _aksiIcon(
                                  Icons.edit_outlined,
                                  'Edit',
                                  () => context.pushNamed(
                                    Routes.kategoriEdit,
                                    pathParameters: {'id': '${item.id}'},
                                    extra: item,
                                  ),
                                ),
                                _aksiIcon(Icons.delete_outline, 'Hapus', () => _hapus(item)),
                              ],
                            ),
                            2,
                            align: Alignment.center,
                          ),
                        ],
                      ),
                    ),
                  if (list.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(30),
                      child: Text(
                        q.isEmpty ? 'Belum ada data kategori' : 'Kategori tidak ditemukan',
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
