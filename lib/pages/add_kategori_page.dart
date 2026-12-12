import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/kategori_bloc.dart';

import '../models/kategori.dart';
import '../routes/router.dart';

class AddKategoriPage extends StatefulWidget {
  final Kategori? item; // null = tambah, ada isi = edit
  const AddKategoriPage({super.key, this.item});

  @override
  State<AddKategoriPage> createState() => _AddKategoriPageState();
}

class _AddKategoriPageState extends State<AddKategoriPage> {
  final formKey = GlobalKey<FormState>();
  late final code = TextEditingController(text: '${widget.item?.code ?? ''}');
  late final namaKategori = TextEditingController(text: '${widget.item?.namaKategori ?? ''}');
  late final deskripsi = TextEditingController(text: '${widget.item?.deskripsi ?? ''}');

  @override
  void dispose() {
    code.dispose();
    namaKategori.dispose();
    deskripsi.dispose();
    super.dispose();
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    final data = Kategori(
      id: widget.item?.id,
      code: code.text.trim(),
      namaKategori: namaKategori.text.trim(),
      deskripsi: deskripsi.text.trim().isEmpty ? null : deskripsi.text.trim(),
    );
    context.read<KategoriBloc>().add(
          widget.item == null ? KategoriEventSave(data) : KategoriEventUpdate(data),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<KategoriBloc, KategoriState>(
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        if (state is KategoriStateSaved) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
          context.pop();
        } else if (state is KategoriStateError) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.item == null ? 'Tambah Kategori' : 'Detail Kategori'),
          actions: [
            if (widget.item != null)
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => context.read<KategoriBloc>().add(KategoriEventDelete(widget.item!.id!)),
              ),
          ],
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              TextFormField(controller: code, decoration: const InputDecoration(labelText: 'Kode'), validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: namaKategori, decoration: const InputDecoration(labelText: 'Nama kategori'), validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: deskripsi, decoration: const InputDecoration(labelText: 'Deskripsi')),
              const SizedBox(height: 16),
              FilledButton(onPressed: save, child: const Text('Simpan')),
            ]),
          ),
        ),
      ),
    );
  }
}
