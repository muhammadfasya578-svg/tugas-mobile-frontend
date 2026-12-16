part of 'produk_bloc.dart';

sealed class ProdukEvent {}

class ProdukEventLoadList extends ProdukEvent {}

class ProdukEventSave extends ProdukEvent {
  final Produk produk;
  ProdukEventSave(this.produk);
}

class ProdukEventUpdate extends ProdukEvent {
  final Produk produk;
  ProdukEventUpdate(this.produk);
}

class ProdukEventDelete extends ProdukEvent {
  final int id;
  ProdukEventDelete(this.id);
}
