part of 'kategori_bloc.dart';

sealed class KategoriState {}

final class KategoriStateInitial extends KategoriState {}

final class KategoriStateLoading extends KategoriState {}

final class KategoriStateLoadedList extends KategoriState {
  final List<Kategori> list;
  KategoriStateLoadedList(this.list);
}

final class KategoriStateSaved extends KategoriState {
  final String message;
  KategoriStateSaved(this.message);
}

final class KategoriStateError extends KategoriState {
  final String message;
  KategoriStateError(this.message);
}
