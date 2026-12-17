import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tugas_mobile/bloc/pelanggan/pelanggan_bloc.dart';

import '../../bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import '../../bloc/produk/produk_bloc.dart';
import '../../bloc/transaksi/transaksi_bloc.dart';
import '../../models/transaksi.dart';
import '../../routes/router.dart';
import '../../widgets/main_layout.dart';

class AddTransaksiPage extends StatefulWidget {
  final Transaksi? item; // null = tambah, ada isi = edit
  const AddTransaksiPage({super.key, this.item});

  @override
  State<AddTransaksiPage> createState() => _AddTransaksiPageState();
}

class _AddTransaksiPageState extends State<AddTransaksiPage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _line = Color(0xFFE5E7EB);

  final formKey = GlobalKey<FormState>();
  late int? produkId = widget.item?.produkId;
  late int? pelangganId = widget.item?.pelangganId;
  late int? metodePembayaranId = widget.item?.metodePembayaranId;
  late final jumlah = TextEditingController(
    text: '${widget.item?.jumlah ?? ''}',
  );
  late final dibayar = TextEditingController(
    text: '${widget.item?.dibayar ?? ''}',
  );
  late final catatan = TextEditingController(text: widget.item?.catatan ?? '');

  @override
  void initState() {
    super.initState();
    context.read<PelangganBloc>().add(PelangganEventLoadList());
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

  String _rp(num? amount) {
    final digits = (amount ?? 0).round().abs().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
      buffer.write(digits[i]);
    }
    return 'Rp $buffer';
  }

  // harga satuan produk yang sedang dipilih (0 kalau belum dipilih)
  int get _harga {
    final s = context.read<ProdukBloc>().state;
    if (s is! ProdukStateLoadedList) return 0;
    return s.list.where((o) => o.id == produkId).firstOrNull?.harga ?? 0;
  }

  int get _total => _harga * (int.tryParse(jumlah.text) ?? 0);
  int get _uangkembali => _total - (int.tryParse(dibayar.text) ?? 0);

  void save() {
    if (!formKey.currentState!.validate()) return;
    final data = Transaksi(
      id: widget.item?.id,
      pelangganId: pelangganId,
      produkId: produkId,
      metodePembayaranId: metodePembayaranId,
      jumlah: int.tryParse(jumlah.text) ?? 0,
      dibayar: int.tryParse(dibayar.text) ?? 0,
      catatan: catatan.text.trim().isEmpty ? null : catatan.text.trim(),
    );
    context.read<TransaksiBloc>().add(
      widget.item == null
          ? TransaksiEventSave(data)
          : TransaksiEventUpdate(data),
    );
  }

  Future<void> _hapus() async {
    final id = widget.item?.id;
    if (id == null) return;
    final bloc = context.read<TransaksiBloc>();
    final ya = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Hapus data ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ya == true) bloc.add(TransaksiEventDelete(id));
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: Routes.transaksi,
      child: BlocConsumer<TransaksiBloc, TransaksiState>(
        listener: (context, state) {
          final messenger = ScaffoldMessenger.of(context);
          if (state is TransaksiStateSaved) {
            messenger.showSnackBar(SnackBar(content: Text(state.message)));
            context.pop();
          } else if (state is TransaksiStateError) {
            messenger.showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final loading = state is TransaksiStateLoading;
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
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
                                  widget.item == null
                                      ? 'Tambah Transaksi'
                                      : 'Edit Transaksi',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: _navy,
                                  ),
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
                              // ===== Pelanggan =====
                              BlocBuilder<PelangganBloc, PelangganState>(
                                builder: (context, pState) {
                                  if (pState is PelangganStateError) {
                                    return Text(pState.message);
                                  }
                                  if (pState is! PelangganStateLoadedList) {
                                    return const LinearProgressIndicator();
                                  }
                                  return DropdownButtonFormField<int>(
                                    initialValue: pelangganId,
                                    isExpanded: true,
                                    decoration: _input('Pelanggan'),
                                    items: [
                                      for (final o in pState.list)
                                        DropdownMenuItem(
                                          value: o.id,
                                          child: Text(o.namaPelanggan ?? '-'),
                                        ),
                                    ],
                                    onChanged: (v) => pelangganId = v,
                                    validator: (v) =>
                                        v == null ? 'Wajib dipilih' : null,
                                  );
                                },
                              ),
                              const SizedBox(height: 16),

                              // ===== Produk + harga satuan =====
                              BlocBuilder<ProdukBloc, ProdukState>(
                                builder: (context, pState) {
                                  if (pState is ProdukStateError) {
                                    return Text(pState.message);
                                  }
                                  if (pState is! ProdukStateLoadedList) {
                                    return const LinearProgressIndicator();
                                  }
                                  final terpilih = pState.list
                                      .where((o) => o.id == produkId)
                                      .firstOrNull;
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      DropdownButtonFormField<int>(
                                        initialValue: produkId,
                                        isExpanded: true,
                                        decoration: _input('Produk'),
                                        items: [
                                          for (final o in pState.list)
                                            DropdownMenuItem(
                                              value: o.id,
                                              child: Text(
                                                '${o.namaProduk ?? ''} - ${_rp(o.harga)}',
                                              ),
                                            ),
                                        ],
                                        onChanged: (v) =>
                                            setState(() => produkId = v),
                                        validator: (v) =>
                                            v == null ? 'Wajib dipilih' : null,
                                      ),
                                      if (terpilih != null)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8,
                                            left: 4,
                                          ),
                                          child: Text(
                                            'Harga satuan: ${_rp(terpilih.harga)}',
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                              const SizedBox(height: 16),

                              // ===== Metode pembayaran =====
                              BlocBuilder<
                                MetodePembayaranBloc,
                                MetodePembayaranState
                              >(
                                builder: (context, mState) {
                                  if (mState is MetodePembayaranStateError) {
                                    return Text(mState.message);
                                  }
                                  if (mState
                                      is! MetodePembayaranStateLoadedList) {
                                    return const LinearProgressIndicator();
                                  }
                                  return DropdownButtonFormField<int>(
                                    initialValue: metodePembayaranId,
                                    isExpanded: true,
                                    decoration: _input('Pembayaran'),
                                    items: [
                                      for (final o in mState.list)
                                        DropdownMenuItem(
                                          value: o.id,
                                          child: Text(o.namaMetode ?? ''),
                                        ),
                                    ],
                                    onChanged: (v) => metodePembayaranId = v,
                                    validator: (v) =>
                                        v == null ? 'Wajib dipilih' : null,
                                  );
                                },
                              ),
                              const SizedBox(height: 16),

                              // ===== Jumlah + total =====
                              TextFormField(
                                controller: jumlah,
                                decoration: _input('Jumlah'),
                                keyboardType: TextInputType.number,
                                onChanged: (_) => setState(() {}),
                                validator: (v) {
                                  if (v == null || v.isEmpty) {
                                    return 'Wajib diisi';
                                  }
                                  final n = int.tryParse(v);
                                  if (n == null) return 'Harus angka';
                                  return n < 1 ? 'Minimal 1' : null;
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 8, left: 4),
                                child: Text(
                                  'Total: ${_rp(_total)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: _navy,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // ===== Uang dibayar =====
                              TextFormField(
                                controller: dibayar,
                                onChanged: (_) => setState(() {}),
                                decoration: _input('Uang dibayar'),
                                keyboardType: TextInputType.number,
                                validator: (v) {
                                  if (v == null || v.isEmpty) {
                                    return 'Wajib diisi';
                                  }
                                  final n = int.tryParse(v);
                                  if (n == null) return 'Harus angka';
                                  return n < _total ? 'Uang kurang' : null;
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 8, left: 4),
                                child: Text(
                                  'Uang kembalian: ${_rp(_uangkembali)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: _navy,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: catatan,
                                decoration: _input('Catatan'),
                                maxLines: 3,
                              ),
                              const SizedBox(height: 24),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  OutlinedButton(
                                    onPressed: loading
                                        ? null
                                        : () => context.pop(),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: _navy,
                                      side: const BorderSide(color: _line),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                    child: const Text('Batal'),
                                  ),
                                  const SizedBox(width: 12),
                                  ElevatedButton(
                                    onPressed: loading ? null : save,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: _btnBlue,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                    child: loading
                                        ? const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : const Text(
                                            'Simpan',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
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