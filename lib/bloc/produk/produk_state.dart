part of 'produk_bloc.dart';

sealed class ProdukState {}

final class ProdukStateInitial extends ProdukState {}

final class ProdukStateLoading extends ProdukState {}

final class ProdukStateLoadedList extends ProdukState {
  final List<Produk> list;
  ProdukStateLoadedList(this.list);
}

final class ProdukStateSaved extends ProdukState {
  final String message;
  ProdukStateSaved(this.message);
}

final class ProdukStateError extends ProdukState {
  final String message;
  ProdukStateError(this.message);
}
