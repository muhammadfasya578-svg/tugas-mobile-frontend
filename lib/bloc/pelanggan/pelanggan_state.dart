part of 'pelanggan_bloc.dart';

sealed class PelangganState {}

final class PelangganStateInitial extends PelangganState {}

final class PelangganStateLoading extends PelangganState {}

final class PelangganStateLoadedList extends PelangganState {
  final List<Pelanggan> list;
  PelangganStateLoadedList(this.list);
}

final class PelangganStateSaved extends PelangganState {
  final String message;
  PelangganStateSaved(this.message);
}

final class PelangganStateError extends PelangganState {
  final String message;
  PelangganStateError(this.message);
}
