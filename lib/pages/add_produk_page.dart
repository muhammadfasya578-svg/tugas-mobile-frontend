import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/produk_bloc.dart';
import '../bloc/kategori_bloc.dart';
import '../bloc/suplaer_bloc.dart';
import '../models/produk.dart';
import '../routes/router.dart';

class AddProdukPage extends StatefulWidget {
  final Produk? item; // null = tambah, ada isi = edit
  const AddProdukPage({super.key, this.item});

  @override
  State<AddProdukPage> createState() => _AddProdukPageState();
}

class _AddProdukPageState extends State<AddProdukPage> {
  final formKey = GlobalKey<FormState>();
  late final code = TextEditingController(text: '${widget.item?.code ?? ''}');
  late final namaProduk = TextEditingController(text: '${widget.item?.namaProduk ?? ''}');
  late final deskripsi = TextEditingController(text: '${widget.item?.deskripsi ?? ''}');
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
    code.dispose();
    namaProduk.dispose();
    deskripsi.dispose();
    harga.dispose();
    super.dispose();
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    final data = Produk(
      id: widget.item?.id,
      code: code.text.trim(),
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

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProdukBloc, ProdukState>(
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        if (state is ProdukStateSaved) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
          context.pop();
        } else if (state is ProdukStateError) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.item == null ? 'Tambah Produk' : 'Detail Produk'),
          actions: [
            if (widget.item != null)
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => context.read<ProdukBloc>().add(ProdukEventDelete(widget.item!.id!)),
              ),
          ],
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              TextFormField(controller: code, decoration: const InputDecoration(labelText: 'Kode'), validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: namaProduk, decoration: const InputDecoration(labelText: 'Nama produk'), validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: deskripsi, decoration: const InputDecoration(labelText: 'Deskripsi')),
              TextFormField(controller: harga, decoration: const InputDecoration(labelText: 'Harga'), keyboardType: TextInputType.number, validator: (v) { if (v!.isEmpty) return 'Wajib diisi'; return int.tryParse(v) == null ? 'Harus angka' : null; }),
              BlocBuilder<KategoriBloc, KategoriState>(
                builder: (context, state) {
                  if (state is KategoriStateError) return Text(state.message);
                  if (state is! KategoriStateLoadedList) return const LinearProgressIndicator();
                  return DropdownButtonFormField<int>(
                    initialValue: kategoriId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Kategori'),
                    items: [
                      for (final o in state.list) DropdownMenuItem(value: o.id, child: Text(o.namaKategori ?? '')),
                    ],
                    onChanged: (v) => kategoriId = v,
                    validator: (v) => v == null ? 'Wajib dipilih' : null,
                  );
                },
              ),
              BlocBuilder<SuplaerBloc, SuplaerState>(
                builder: (context, state) {
                  if (state is SuplaerStateError) return Text(state.message);
                  if (state is! SuplaerStateLoadedList) return const LinearProgressIndicator();
                  return DropdownButtonFormField<int>(
                    initialValue: suplaerId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Suplaer'),
                    items: [
                      const DropdownMenuItem(value: null, child: Text('- tidak ada -')),
                      for (final o in state.list) DropdownMenuItem(value: o.id, child: Text(o.namaSuplaer ?? '')),
                    ],
                    onChanged: (v) => suplaerId = v,
                  );
                },
              ),
              const SizedBox(height: 16),
              FilledButton(onPressed: save, child: const Text('Simpan')),
            ]),
          ),
        ),
      ),
    );
  }
}
