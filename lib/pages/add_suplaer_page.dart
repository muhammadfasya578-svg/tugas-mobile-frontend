import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/suplaer_bloc.dart';

import '../models/suplaer.dart';
import '../routes/router.dart';

class AddSuplaerPage extends StatefulWidget {
  final Suplaer? item; // null = tambah, ada isi = edit
  const AddSuplaerPage({super.key, this.item});

  @override
  State<AddSuplaerPage> createState() => _AddSuplaerPageState();
}

class _AddSuplaerPageState extends State<AddSuplaerPage> {
  final formKey = GlobalKey<FormState>();
  late final code = TextEditingController(text: '${widget.item?.code ?? ''}');
  late final namaSuplaer = TextEditingController(text: '${widget.item?.namaSuplaer ?? ''}');
  late final noHp = TextEditingController(text: '${widget.item?.noHp ?? ''}');
  late final email = TextEditingController(text: '${widget.item?.email ?? ''}');
  late final alamat = TextEditingController(text: '${widget.item?.alamat ?? ''}');

  @override
  void dispose() {
    code.dispose();
    namaSuplaer.dispose();
    noHp.dispose();
    email.dispose();
    alamat.dispose();
    super.dispose();
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    final data = Suplaer(
      id: widget.item?.id,
      code: code.text.trim(),
      namaSuplaer: namaSuplaer.text.trim(),
      noHp: noHp.text.trim().isEmpty ? null : noHp.text.trim(),
      email: email.text.trim().isEmpty ? null : email.text.trim(),
      alamat: alamat.text.trim().isEmpty ? null : alamat.text.trim(),
    );
    context.read<SuplaerBloc>().add(
          widget.item == null ? SuplaerEventSave(data) : SuplaerEventUpdate(data),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SuplaerBloc, SuplaerState>(
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        if (state is SuplaerStateSaved) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
          context.pop();
        } else if (state is SuplaerStateError) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.item == null ? 'Tambah Suplaer' : 'Detail Suplaer'),
          actions: [
            if (widget.item != null)
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => context.read<SuplaerBloc>().add(SuplaerEventDelete(widget.item!.id!)),
              ),
          ],
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              TextFormField(controller: code, decoration: const InputDecoration(labelText: 'Kode'), validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: namaSuplaer, decoration: const InputDecoration(labelText: 'Nama suplaer'), validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: noHp, decoration: const InputDecoration(labelText: 'No HP')),
              TextFormField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
              TextFormField(controller: alamat, decoration: const InputDecoration(labelText: 'Alamat')),
              const SizedBox(height: 16),
              FilledButton(onPressed: save, child: const Text('Simpan')),
            ]),
          ),
        ),
      ),
    );
  }
}
