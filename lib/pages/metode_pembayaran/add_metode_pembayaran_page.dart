import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import '../../models/metode_pembayaran.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class AddMetodePembayaranPage extends StatefulWidget {
  final MetodePembayaran? item; // null = tambah, ada isi = edit
  const AddMetodePembayaranPage({super.key, this.item});

  @override
  State<AddMetodePembayaranPage> createState() => _AddMetodePembayaranPageState();
}

class _AddMetodePembayaranPageState extends State<AddMetodePembayaranPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);

  final formKey = GlobalKey<FormState>();
  late final namaMetode = TextEditingController(text: widget.item?.namaMetode ?? '');
  late final namaBank = TextEditingController(text: widget.item?.namaBank ?? '');
  late final noRekening = TextEditingController(text: widget.item?.noRekening ?? '');

  @override
  void dispose() {
    namaMetode.dispose();
    namaBank.dispose();
    noRekening.dispose();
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
    final data = MetodePembayaran(
      id: widget.item?.id,
      code: widget.item?.code,
      namaMetode: namaMetode.text.trim(),
      namaBank: namaBank.text.trim().isEmpty ? null : namaBank.text.trim(),
      noRekening: noRekening.text.trim().isEmpty ? null : noRekening.text.trim(),
    );
    context.read<MetodePembayaranBloc>().add(
          widget.item == null ? MetodePembayaranEventSave(data) : MetodePembayaranEventUpdate(data),
        );
  }

  Future<void> _hapus() async {
    final id = widget.item?.id;
    if (id == null) return;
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

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: Routes.metodePembayaran,
      child: BlocConsumer<MetodePembayaranBloc, MetodePembayaranState>(
        listener: (context, state) {
          final messenger = ScaffoldMessenger.of(context);
          if (state is MetodePembayaranStateSaved) {
            messenger.showSnackBar(SnackBar(content: Text(state.message)));
            context.pop();
          } else if (state is MetodePembayaranStateError) {
            messenger.showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final loading = state is MetodePembayaranStateLoading;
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
                                  widget.item == null ? 'Tambah Metode Pembayaran' : 'Edit Metode Pembayaran',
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
                                controller: namaMetode,
                                decoration: _input('Nama metode'),
                                validator: (v) => v!.trim().isEmpty ? 'Wajib diisi' : null,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: namaBank,
                                decoration: _input('Nama bank'),
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: noRekening,
                                decoration: _input('No rekening'),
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
