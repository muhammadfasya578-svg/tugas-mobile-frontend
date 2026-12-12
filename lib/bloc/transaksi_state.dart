part of 'transaksi_bloc.dart';

sealed class TransaksiState {}

final class TransaksiStateInitial extends TransaksiState {}

final class TransaksiStateLoading extends TransaksiState {}

final class TransaksiStateLoadedList extends TransaksiState {
  final List<Transaksi> list;
  TransaksiStateLoadedList(this.list);
}

final class TransaksiStateSaved extends TransaksiState {
  final String message;
  TransaksiStateSaved(this.message);
}

final class TransaksiStateError extends TransaksiState {
  final String message;
  TransaksiStateError(this.message);
}
