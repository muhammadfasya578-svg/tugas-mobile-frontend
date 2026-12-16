part of 'transaksi_bloc.dart';

sealed class TransaksiEvent {}

class TransaksiEventLoadList extends TransaksiEvent {}

class TransaksiEventSave extends TransaksiEvent {
  final Transaksi transaksi;
  TransaksiEventSave(this.transaksi);
}

class TransaksiEventUpdate extends TransaksiEvent {
  final Transaksi transaksi;
  TransaksiEventUpdate(this.transaksi);
}

class TransaksiEventDelete extends TransaksiEvent {
  final int id;
  TransaksiEventDelete(this.id);
}
