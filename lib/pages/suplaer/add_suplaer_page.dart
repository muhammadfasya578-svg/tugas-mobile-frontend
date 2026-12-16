import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/suplaer/suplaer_bloc.dart';
import '../../models/suplaer.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class AddSuplaerPage extends StatefulWidget {
  final Suplaer? item; // null = tambah, ada isi = edit
  const AddSuplaerPage({super.key, this.item});

  @override
  State<AddSuplaerPage> createState() => _AddSuplaerPageState();
}

class _AddSuplaerPageState extends State<AddSuplaerPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);

  final formKey = GlobalKey<FormState>();
  late final namaSuplaer = TextEditingController(text: widget.item?.namaSuplaer ?? '');
  late final noHp = TextEditingController(text: widget.item?.noHp ?? '');
  late final email = TextEditingController(text: widget.item?.email ?? '');
  late final alamat = TextEditingController(text: widget.item?.alamat ?? '');

  @override
  void dispose() {
    namaSuplaer.dispose();
    noHp.dispose();
    email.dispose();
    alamat.dispose();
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
    final data = Suplaer(
      id: widget.item?.id,
      code: widget.item?.code,
      namaSuplaer: namaSuplaer.text.trim(),
      noHp: noHp.text.trim().isEmpty ? null : noHp.text.trim(),
      email: email.text.trim().isEmpty ? null : email.text.trim(),
      alamat: alamat.text.trim().isEmpty ? null : alamat.text.trim(),
    );
    context.read<SuplaerBloc>().add(
          widget.item == null ? SuplaerEventSave(data) : SuplaerEventUpdate(data),
        );
  }

  Future<void> _hapus() async {
    final id = widget.item?.id;
    if (id == null) return;
    final bloc = context.read<SuplaerBloc>();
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
    if (ya == true) bloc.add(SuplaerEventDelete(id));
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: Routes.suplaer,
      child: BlocConsumer<SuplaerBloc, SuplaerState>(
        listener: (context, state) {
          final messenger = ScaffoldMessenger.of(context);
          if (state is SuplaerStateSaved) {
            messenger.showSnackBar(SnackBar(content: Text(state.message)));
            context.pop();
          } else if (state is SuplaerStateError) {
            messenger.showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final loading = state is SuplaerStateLoading;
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
                                  widget.item == null ? 'Tambah Suplaer' : 'Edit Suplaer',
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
                                controller: namaSuplaer,
                                decoration: _input('Nama suplaer'),
                                validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: noHp,
                                decoration: _input('No HP'),
                                keyboardType: TextInputType.phone,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: email,
                                decoration: _input('Email'),
                                keyboardType: TextInputType.emailAddress,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: alamat,
                                decoration: _input('Alamat'),
                                maxLines: 3,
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
