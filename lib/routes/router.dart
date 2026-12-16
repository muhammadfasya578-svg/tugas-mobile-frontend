import 'package:go_router/go_router.dart';

import '../models/kategori.dart';
import '../models/metode_pembayaran.dart';
import '../models/pelanggan.dart';
import '../models/produk.dart';
import '../models/suplaer.dart';
import '../pages/kategori/add_kategori_page.dart';
import '../pages/metode_pembayaran/add_metode_pembayaran_page.dart';
import '../pages/pelanggan/add_pelanggan_page.dart';
import '../pages/pelanggan/detail_pelanggan_page.dart';
import '../pages/pelanggan/pelanggan_page.dart';
import '../pages/produk/add_produk_page.dart';
import '../pages/suplaer/add_suplaer_page.dart';
import '../pages/transaksi/add_transaksi_page.dart';
import '../pages/kategori/detail_kategori_page.dart';
import '../pages/metode_pembayaran/detail_metode_pembayaran_page.dart';
import '../pages/produk/detail_produk_page.dart';
import '../pages/suplaer/detail_suplaer_page.dart';
import '../pages/kategori/kategori_page.dart';
import '../pages/metode_pembayaran/metode_pembayaran_page.dart';
import '../pages/produk/produk_page.dart';
import '../pages/suplaer/suplaer_page.dart';
import '../pages/transaksi/transaksi_page.dart';
import '../models/transaksi.dart';
import '../pages/transaksi/detail_transaksi_page.dart';
import '../pages/error.dart';
import '../pages/home_page.dart';
export 'package:go_router/go_router.dart';

part 'route_name.dart';

final router = GoRouter(
  errorBuilder: (context, state) => const ErrorPage(),
  routes: [
    GoRoute(
      path: '/',
      name: Routes.home,
      builder: (context, state) => const HomePage(),
      routes: [
        GoRoute(
          path: 'kategori',
          name: Routes.kategori,
          builder: (context, state) => const KategoriPage(),
          routes: [
            GoRoute(
              path: 'tambah',
              name: Routes.kategoriAdd,
              builder: (context, state) => const AddKategoriPage(),
            ),
            GoRoute(
              path: ':id',
              name: Routes.kategoriDetail,
              builder: (context, state) => DetailKategoriPage(item: state.extra as Kategori),
              routes: [
                GoRoute(
                  path: 'edit',
                  name: Routes.kategoriEdit,
                  builder: (context, state) => AddKategoriPage(item: state.extra as Kategori),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: 'suplaer',
          name: Routes.suplaer,
          builder: (context, state) => const SuplaerPage(),
          routes: [
            GoRoute(
              path: 'tambah',
              name: Routes.suplaerAdd,
              builder: (context, state) => const AddSuplaerPage(),
            ),
            GoRoute(
              path: ':id',
              name: Routes.suplaerDetail,
              builder: (context, state) => DetailSuplaerPage(item: state.extra as Suplaer),
              routes: [
                GoRoute(
                  path: 'edit',
                  name: Routes.suplaerEdit,
                  builder: (context, state) => AddSuplaerPage(item: state.extra as Suplaer),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: 'produk',
          name: Routes.produk,
          builder: (context, state) => const ProdukPage(),
          routes: [
            GoRoute(
              path: 'tambah',
              name: Routes.produkAdd,
              builder: (context, state) => const AddProdukPage(),
            ),
            GoRoute(
              path: ':id',
              name: Routes.produkDetail,
              builder: (context, state) => DetailProdukPage(item: state.extra as Produk),
              routes: [
                GoRoute(
                  path: 'edit',
                  name: Routes.produkEdit,
                  builder: (context, state) => AddProdukPage(item: state.extra as Produk),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: 'metode-pembayaran',
          name: Routes.metodePembayaran,
          builder: (context, state) => const MetodePembayaranPage(),
          routes: [
            GoRoute(
              path: 'tambah',
              name: Routes.metodePembayaranAdd,
              builder: (context, state) => const AddMetodePembayaranPage(),
            ),
            GoRoute(
              path: ':id',
              name: Routes.metodePembayaranDetail,
              builder: (context, state) => DetailMetodePembayaranPage(item: state.extra as MetodePembayaran),
              routes: [
                GoRoute(
                  path: 'edit',
                  name: Routes.metodePembayaranEdit,
                  builder: (context, state) => AddMetodePembayaranPage(item: state.extra as MetodePembayaran),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: 'transaksi',
          name: Routes.transaksi,
          builder: (context, state) => const TransaksiPage(),
          routes: [
            GoRoute(
              path: 'tambah',
              name: Routes.transaksiAdd,
              builder: (context, state) => const AddTransaksiPage(),
            ),
            GoRoute(
              path: ':id',
              name: Routes.transaksiDetail,
              builder: (context, state) => DetailTransaksiPage(item: state.extra as Transaksi),
            ),
          ],
        ),
        GoRoute(
          path: 'pelanggan',
          name: Routes.pelanggan,
          builder: (context, state) => const PelangganPage(),
          routes: [
            GoRoute(
              path: 'tambah',
              name: Routes.pelangganAdd,
              builder: (context, state) => const AddPelangganPage(),
            ),
            GoRoute(
              path: ':id',
              name: Routes.pelangganDetail,
              builder: (context, state) => DetailPelangganPage(item: state.extra as Pelanggan),
              routes: [
                GoRoute(
                  path: 'edit',
                  name: Routes.pelangganEdit,
                  builder: (context, state) => AddPelangganPage(item: state.extra as Pelanggan),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
