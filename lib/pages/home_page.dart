import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/kategori/kategori_bloc.dart';
import '../bloc/metode_pembayaran/metode_pembayaran_bloc.dart';
import '../bloc/produk/produk_bloc.dart';
import '../bloc/suplaer/suplaer_bloc.dart';
import '../bloc/transaksi/transaksi_bloc.dart';
import '../models/transaksi.dart';
import '../routes/router.dart';
import '../widgets/main_layout.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _navy = Color(0xFF0F2A4A);
  static const _blue = Color(0xFF1746A2);
  static const _btnBlue = Color(0xFF1D4ED8);
  static const _headerBg = Color(0xFFF1F4F9);
  static const _line = Color(0xFFE5E7EB);

  String _rp(num? amount) {
    final value = (amount ?? 0).round();
    final sign = value < 0 ? '-' : '';
    final digits = value.abs().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
      buffer.write(digits[i]);
    }
    return '${sign}Rp $buffer';
  }

  @override
  void initState() {
    super.initState();
    context.read<TransaksiBloc>().add(TransaksiEventLoadList());
    context.read<ProdukBloc>().add(ProdukEventLoadList());
    context.read<KategoriBloc>().add(KategoriEventLoadList());
    context.read<SuplaerBloc>().add(SuplaerEventLoadList());
    context.read<MetodePembayaranBloc>().add(MetodePembayaranEventLoadList());
  }

  @override
  Widget build(BuildContext context) {
    final transaksiState = context.watch<TransaksiBloc>().state;
    final produkState = context.watch<ProdukBloc>().state;
    final kategoriState = context.watch<KategoriBloc>().state;
    final suplaerState = context.watch<SuplaerBloc>().state;
    final metodeState = context.watch<MetodePembayaranBloc>().state;

    final transaksiList = transaksiState is TransaksiStateLoadedList
        ? transaksiState.list
        : <Transaksi>[];
    final totalPenjualan = transaksiList.fold<int>(
      0,
      (sum, t) => sum + (t.totalHarga ?? 0),
    );
    final produkCount = produkState is ProdukStateLoadedList
        ? produkState.list.length
        : 0;
    final kategoriCount = kategoriState is KategoriStateLoadedList
        ? kategoriState.list.length
        : 0;
    final suplaerCount = suplaerState is SuplaerStateLoadedList
        ? suplaerState.list.length
        : 0;
    final metodeCount = metodeState is MetodePembayaranStateLoadedList
        ? metodeState.list.length
        : 0;

    return MainLayout(
      currentRoute: Routes.home,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStats(
              totalPenjualan: totalPenjualan,
              transaksiCount: transaksiList.length,
              produkCount: produkCount,
              kategoriCount: kategoriCount,
              suplaerCount: suplaerCount,
              metodeCount: metodeCount,
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: 12,
                runSpacing: 10,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text(
                    'Transaksi Terbaru',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _navy,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: () => context.goNamed(Routes.transaksi),
                        child: const Text('Lihat Semua',style: TextStyle(color: Color(0xFF0F2A4A)),),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () => context.pushNamed(Routes.transaksiAdd),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _btnBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          '+ Tambah Transaksi',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildRecentTransactions(transaksiState, transaksiList),
          ],
        ),
      ),
    );
  }

  Widget _buildStats({
    required int totalPenjualan,
    required int transaksiCount,
    required int produkCount,
    required int kategoriCount,
    required int suplaerCount,
    required int metodeCount,
  }) {
    Widget divider() => const VerticalDivider(
      width: 1,
      thickness: 1,
      indent: 20,
      endIndent: 20,
      color: _line,
    );

    final highlightCard = Container(
      color: const Color(0xFFE8EFFD),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total penjualan', style: TextStyle(color: _blue)),
                  const SizedBox(height: 6),
                  Text(
                    _rp(totalPenjualan),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: _navy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$transaksiCount transaksi tercatat',
                    style: const TextStyle(color: _blue),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 760) {
          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                IntrinsicHeight(child: highlightCard),
                const Divider(height: 1, color: _line),
                Row(
                  children: [
                    Expanded(
                      child: _StatItem(
                        title: 'Produk',
                        value: '$produkCount',
                        subtitle: '$kategoriCount kategori',
                        onTap: () => context.goNamed(Routes.produk),
                      ),
                    ),
                    Expanded(
                      child: _StatItem(
                        title: 'Suplaer',
                        value: '$suplaerCount',
                        subtitle: 'Mitra terdaftar',
                        onTap: () => context.goNamed(Routes.suplaer),
                      ),
                    ),
                    Expanded(
                      child: _StatItem(
                        title: 'Pembayaran',
                        value: '$metodeCount',
                        subtitle: 'Metode aktif',
                        onTap: () => context.goNamed(Routes.metodePembayaran),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          clipBehavior: Clip.antiAlias,
          child: IntrinsicHeight(
            child: Row(
              children: [
                Expanded(flex: 2, child: highlightCard),
                Expanded(
                  child: _StatItem(
                    title: 'Produk',
                    value: '$produkCount',
                    subtitle: '$kategoriCount kategori',
                    onTap: () => context.goNamed(Routes.produk),
                  ),
                ),
                divider(),
                Expanded(
                  child: _StatItem(
                    title: 'Suplaer',
                    value: '$suplaerCount',
                    subtitle: 'Mitra terdaftar',
                    onTap: () => context.goNamed(Routes.suplaer),
                  ),
                ),
                divider(),
                Expanded(
                  child: _StatItem(
                    title: 'Pembayaran',
                    value: '$metodeCount',
                    subtitle: 'Metode aktif',
                    onTap: () => context.goNamed(Routes.metodePembayaran),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRecentTransactions(TransaksiState state, List<Transaksi> list) {
    if (state is TransaksiStateLoading || state is TransaksiStateInitial) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (state is TransaksiStateError) {
      return Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: TextButton(
              onPressed: () =>
                  context.read<TransaksiBloc>().add(TransaksiEventLoadList()),
              child: Text(
                '${state.message}\nKetuk untuk coba lagi',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      );
    }

    final recent = list.take(5).toList();
    const headStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 13,
      color: _navy,
    );

    Widget cell(
      Widget child,
      int flex, {
      Alignment align = Alignment.centerLeft,
    }) {
      return Expanded(
        flex: flex,
        child: Align(alignment: align, child: child),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth < 720 ? 720.0 : constraints.maxWidth;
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
                    color: _headerBg,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 18,
                    ),
                    child: Row(
                      children: [
                        cell(const Text('Kode', style: headStyle), 3),
                        cell(const Text('Produk', style: headStyle), 3),
                        cell(
                          const Text('Jumlah', style: headStyle),
                          1,
                          align: Alignment.centerRight,
                        ),
                        cell(
                          const Text('Total', style: headStyle),
                          2,
                          align: Alignment.centerRight,
                        ),
                        cell(
                          const Text('Dibayar', style: headStyle),
                          2,
                          align: Alignment.centerRight,
                        ),
                        cell(
                          const Text('Aksi', style: headStyle),
                          2,
                          align: Alignment.centerRight,
                        ),
                      ],
                    ),
                  ),
                  for (final item in recent)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 8,
                      ),
                      decoration: const BoxDecoration(
                        border: Border(bottom: BorderSide(color: _line)),
                      ),
                      child: Row(
                        children: [
                          cell(
                            Text(
                              item.code ?? '-',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _navy,
                              ),
                            ),
                            3,
                          ),
                          cell(Text(item.productName ?? '-'), 3),
                          cell(
                            Text('${item.jumlah ?? 0}'),
                            1,
                            align: Alignment.centerRight,
                          ),
                          cell(
                            Text(_rp(item.totalHarga)),
                            2,
                            align: Alignment.centerRight,
                          ),
                          cell(
                            Text(_rp(item.dibayar)),
                            2,
                            align: Alignment.centerRight,
                          ),
                          cell(
                            IconButton(
                              onPressed: () => context.pushNamed(
                                Routes.transaksiDetail,
                                pathParameters: {'id': '${item.id}'},
                                extra: item,
                              ),
                              icon: Icon(Icons.visibility_outlined),
                            ),
                            2,
                            align: Alignment.centerRight,
                          ),
                        ],
                      ),
                    ),

                  if (recent.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(30),
                      child: Text(
                        'Belum ada transaksi',
                        style: TextStyle(color: Colors.black54),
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

class _StatItem extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final VoidCallback? onTap;

  const _StatItem({
    required this.title,
    required this.value,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F2A4A),
              ),
            ),
            const SizedBox(height: 6),
            Text(subtitle, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
