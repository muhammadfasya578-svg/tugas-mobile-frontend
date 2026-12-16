import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/transaksi/transaksi_bloc.dart';
import '../../bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import '../../bloc/produk/produk_bloc.dart';
import '../../models/transaksi.dart';
import '../../routes/router.dart';

class AddTransaksiPage extends StatefulWidget {
  final Transaksi? item; // null = tambah, ada isi = edit
  const AddTransaksiPage({super.key, this.item});

  @override
  State<AddTransaksiPage> createState() => _AddTransaksiPageState();
}

class _AddTransaksiPageState extends State<AddTransaksiPage> {
  final formKey = GlobalKey<FormState>();
  late int? produkId = widget.item?.produkId;
  late int? metodePembayaranId = widget.item?.metodePembayaranId;
  late final jumlah = TextEditingController(text: '${widget.item?.jumlah ?? ''}');
  late final dibayar = TextEditingController(text: '${widget.item?.dibayar ?? ''}');
  late final catatan = TextEditingController(text: '${widget.item?.catatan ?? ''}');

  @override
  void initState() {
    super.initState();
    context.read<ProdukBloc>().add(ProdukEventLoadList());
    context.read<MetodePembayaranBloc>().add(MetodePembayaranEventLoadList());
  }

  @override
  void dispose() {
    jumlah.dispose();
    dibayar.dispose();
    catatan.dispose();
    super.dispose();
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    final data = Transaksi(
      id: widget.item?.id,
      produkId: produkId,
      metodePembayaranId: metodePembayaranId,
      jumlah: int.tryParse(jumlah.text) ?? 0,
      dibayar: int.tryParse(dibayar.text) ?? 0,
      catatan: catatan.text.trim().isEmpty ? null : catatan.text.trim(),
    );
    context.read<TransaksiBloc>().add(
          widget.item == null ? TransaksiEventSave(data) : TransaksiEventUpdate(data),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransaksiBloc, TransaksiState>(
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        if (state is TransaksiStateSaved) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
          context.pop();
        } else if (state is TransaksiStateError) {
          messenger.showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.item == null ? 'Tambah Transaksi' : 'Detail Transaksi'),
          actions: [
            if (widget.item != null)
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => context.read<TransaksiBloc>().add(TransaksiEventDelete(widget.item!.id!)),
              ),
          ],
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              BlocBuilder<ProdukBloc, ProdukState>(
                builder: (context, state) {
                  if (state is ProdukStateError) return Text(state.message);
                  if (state is! ProdukStateLoadedList) return const LinearProgressIndicator();
                  return DropdownButtonFormField<int>(
                    initialValue: produkId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Produk'),
                    items: [
                      for (final o in state.list) DropdownMenuItem(value: o.id, child: Text(o.namaProduk ?? '')),
                    ],
                    onChanged: (v) => produkId = v,
                    validator: (v) => v == null ? 'Wajib dipilih' : null,
                  );
                },
              ),
              BlocBuilder<MetodePembayaranBloc, MetodePembayaranState>(
                builder: (context, state) {
                  if (state is MetodePembayaranStateError) return Text(state.message);
                  if (state is! MetodePembayaranStateLoadedList) return const LinearProgressIndicator();
                  return DropdownButtonFormField<int>(
                    initialValue: metodePembayaranId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Pembayaran'),
                    items: [
                      for (final o in state.list) DropdownMenuItem(value: o.id, child: Text(o.namaMetode ?? '')),
                    ],
                    onChanged: (v) => metodePembayaranId = v,
                    validator: (v) => v == null ? 'Wajib dipilih' : null,
                  );
                },
              ),
              TextFormField(controller: jumlah, decoration: const InputDecoration(labelText: 'Jumlah'), keyboardType: TextInputType.number, validator: (v) { if (v!.isEmpty) return 'Wajib diisi'; return int.tryParse(v) == null ? 'Harus angka' : null; }),
              TextFormField(controller: dibayar, decoration: const InputDecoration(labelText: 'Uang dibayar'), keyboardType: TextInputType.number, validator: (v) { if (v!.isEmpty) return 'Wajib diisi'; return int.tryParse(v) == null ? 'Harus angka' : null; }),
              TextFormField(controller: catatan, decoration: const InputDecoration(labelText: 'Catatan')),
              const SizedBox(height: 16),
              FilledButton(onPressed: save, child: const Text('Simpan')),
            ]),
          ),
        ),
      ),
    );
  }
}
