part of 'metode_pembayaran_bloc.dart';

sealed class MetodePembayaranState {}

final class MetodePembayaranStateInitial extends MetodePembayaranState {}

final class MetodePembayaranStateLoading extends MetodePembayaranState {}

final class MetodePembayaranStateLoadedList extends MetodePembayaranState {
  final List<MetodePembayaran> list;
  MetodePembayaranStateLoadedList(this.list);
}

final class MetodePembayaranStateSaved extends MetodePembayaranState {
  final String message;
  MetodePembayaranStateSaved(this.message);
}

final class MetodePembayaranStateError extends MetodePembayaranState {
  final String message;
  MetodePembayaranStateError(this.message);
}
