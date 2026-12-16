import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/kategori/kategori_bloc.dart';
import '../../bloc/produk/produk_bloc.dart';
import '../../bloc/suplaer/suplaer_bloc.dart';
import '../../models/produk.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class AddProdukPage extends StatefulWidget {
  final Produk? item; // null = tambah, ada isi = edit
  const AddProdukPage({super.key, this.item});

  @override
  State<AddProdukPage> createState() => _AddProdukPageState();
}

class _AddProdukPageState extends State<AddProdukPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);

  final formKey = GlobalKey<FormState>();
  late final namaProduk = TextEditingController(text: widget.item?.namaProduk ?? '');
  late final deskripsi = TextEditingController(text: widget.item?.deskripsi ?? '');
  late final harga = TextEditingController(text: '${widget.item?.harga ?? ''}');
  late int? kategoriId = widget.item?.kategoriId;
  late int? suplaerId = widget.item?.suplaerId;

  @override
  void initState() {
    super.initState();
    context.read<KategoriBloc>().add(KategoriEventLoadList());
    context.read<SuplaerBloc>().add(SuplaerEventLoadList());
  }

  @override
  void dispose() {
    namaProduk.dispose();
    deskripsi.dispose();
    harga.dispose();
    super.dispose();
  }

  InputDecoration _input(String label) => InputDecoration(
        labelText: label,
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: _line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: _line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: _btnBlue, width: 1.5),
        ),
      );

  void save() {
    if (!formKey.currentState!.validate()) return;
    final data = Produk(
      id: widget.item?.id,
      code: widget.item?.code,
      namaProduk: namaProduk.text.trim(),
      deskripsi: deskripsi.text.trim().isEmpty ? null : deskripsi.text.trim(),
      harga: int.tryParse(harga.text) ?? 0,
      kategoriId: kategoriId,
      suplaerId: suplaerId,
    );
    context.read<ProdukBloc>().add(
          widget.item == null ? ProdukEventSave(data) : ProdukEventUpdate(data),
        );
  }

  Future<void> _hapus() async {
    final id = widget.item?.id;
    if (id == null) return;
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

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: Routes.produk,
      child: BlocConsumer<ProdukBloc, ProdukState>(
        listener: (context, state) {
          final messenger = ScaffoldMessenger.of(context);
          if (state is ProdukStateSaved) {
            messenger.showSnackBar(SnackBar(content: Text(state.message)));
            context.pop();
          } else if (state is ProdukStateError) {
            messenger.showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final loading = state is ProdukStateLoading;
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
                  child: Form(
                    key: formKey,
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
                              Expanded(
                                child: Text(
                                  widget.item == null ? 'Tambah Produk' : 'Edit Produk',
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _navy),
                                ),
                              ),
                              if (widget.item != null)
                                IconButton(
                                  onPressed: loading ? null : _hapus,
                                  icon: const Icon(Icons.delete_outline),
                                  color: Colors.black54,
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(26),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextFormField(
                                controller: namaProduk,
                                decoration: _input('Nama produk'),
                                validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: deskripsi,
                                decoration: _input('Deskripsi'),
                                maxLines: 3,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: harga,
                                decoration: _input('Harga'),
                                keyboardType: TextInputType.number,
                                validator: (v) {
                                  if (v!.isEmpty) return 'Wajib diisi';
                                  return int.tryParse(v) == null ? 'Harus angka' : null;
                                },
                              ),
                              const SizedBox(height: 16),
                              BlocBuilder<KategoriBloc, KategoriState>(
                                builder: (context, kState) {
                                  if (kState is KategoriStateError) return Text(kState.message);
                                  if (kState is! KategoriStateLoadedList) return const LinearProgressIndicator();
                                  return DropdownButtonFormField<int>(
                                    initialValue: kategoriId,
                                    isExpanded: true,
                                    decoration: _input('Kategori'),
                                    items: [
                                      for (final o in kState.list)
                                        DropdownMenuItem(value: o.id, child: Text(o.namaKategori ?? '')),
                                    ],
                                    onChanged: (v) => kategoriId = v,
                                    validator: (v) => v == null ? 'Wajib dipilih' : null,
                                  );
                                },
                              ),
                              const SizedBox(height: 16),
                              BlocBuilder<SuplaerBloc, SuplaerState>(
                                builder: (context, sState) {
                                  if (sState is SuplaerStateError) return Text(sState.message);
                                  if (sState is! SuplaerStateLoadedList) return const LinearProgressIndicator();
                                  return DropdownButtonFormField<int>(
                                    initialValue: suplaerId,
                                    isExpanded: true,
                                    decoration: _input('Suplaer'),
                                    items: [
                                      const DropdownMenuItem(value: null, child: Text('- tidak ada -')),
                                      for (final o in sState.list)
                                        DropdownMenuItem(value: o.id, child: Text(o.namaSuplaer ?? '')),
                                    ],
                                    onChanged: (v) => suplaerId = v,
                                  );
                                },
                              ),
                              const SizedBox(height: 24),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  OutlinedButton(
                                    onPressed: loading ? null : () => context.pop(),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: _navy,
                                      side: const BorderSide(color: _line),
                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                    ),
                                    child: const Text('Batal'),
                                  ),
                                  const SizedBox(width: 12),
                                  ElevatedButton(
                                    onPressed: loading ? null : save,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: _btnBlue,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                    ),
                                    child: loading
                                        ? const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                          )
                                        : const Text('Simpan', style: TextStyle(fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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
