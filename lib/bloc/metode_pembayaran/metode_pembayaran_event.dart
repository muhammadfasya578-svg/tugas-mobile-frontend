part of 'metode_pembayaran_bloc.dart';

sealed class MetodePembayaranEvent {}

class MetodePembayaranEventLoadList extends MetodePembayaranEvent {}

class MetodePembayaranEventSave extends MetodePembayaranEvent {
  final MetodePembayaran metodePembayaran;
  MetodePembayaranEventSave(this.metodePembayaran);
}

class MetodePembayaranEventUpdate extends MetodePembayaranEvent {
  final MetodePembayaran metodePembayaran;
  MetodePembayaranEventUpdate(this.metodePembayaran);
}

class MetodePembayaranEventDelete extends MetodePembayaranEvent {
  final int id;
  MetodePembayaranEventDelete(this.id);
}
