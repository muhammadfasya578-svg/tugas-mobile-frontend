import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/metode_pembayaran_bloc.dart';

import '../models/metode_pembayaran.dart';
import '../routes/router.dart';

class AddMetodePembayaranPage extends StatefulWidget {
  final MetodePembayaran? item; // null = tambah, ada isi = edit
  const AddMetodePembayaranPage({super.key, this.item});

  @override
  State<AddMetodePembayaranPage> createState() => _AddMetodePembayaranPageState();
}

class _AddMetodePembayaranPageState extends State<AddMetodePembayaranPage> {
  final formKey = GlobalKey<FormState>();
  late final code = TextEditingController(text: '${widget.item?.code ?? ''}');
  late final namaMetode = TextEditingController(text: '${widget.item?.namaMetode ?? ''}');
  late final namaBank = TextEditingController(text: '${widget.item?.namaBank ?? ''}');
  late final noRekening = TextEditingController(text: '${widget.item?.noRekening ?? ''}');

  @override
  void dispose() {
    code.dispose();
    namaMetode.dispose();
    namaBank.dispose();
    noRekening.dispose();
    super.dispose();
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    final data = MetodePembayaran(
      id: widget.item?.id,
      code: code.text.trim(),
      namaMetode: namaMetode.text.trim(),
      namaBank: namaBank.text.trim().isEmpty ? null : namaBank.text.trim(),
      noRekening: noRekening.text.trim().isEmpty ? null : noRekening.text.trim(),
    );
    context.read<MetodePembayaranBloc>().add(
          widget.item == null ? MetodePembayaranEventSave(data) : MetodePembayaranEventUpdate(data),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MetodePembayaranBloc, MetodePembayaranState>(
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        if (state is MetodePembayaranStateSaved) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
          context.pop();
        } else if (state is MetodePembayaranStateError) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.item == null ? 'Tambah Metode Pembayaran' : 'Detail Metode Pembayaran'),
          actions: [
            if (widget.item != null)
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => context.read<MetodePembayaranBloc>().add(MetodePembayaranEventDelete(widget.item!.id!)),
              ),
          ],
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              TextFormField(controller: code, decoration: const InputDecoration(labelText: 'Kode'), validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: namaMetode, decoration: const InputDecoration(labelText: 'Nama metode'), validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: namaBank, decoration: const InputDecoration(labelText: 'Nama bank')),
              TextFormField(controller: noRekening, decoration: const InputDecoration(labelText: 'No rekening')),
              const SizedBox(height: 16),
              FilledButton(onPressed: save, child: const Text('Simpan')),
            ]),
          ),
        ),
      ),
    );
  }
}
