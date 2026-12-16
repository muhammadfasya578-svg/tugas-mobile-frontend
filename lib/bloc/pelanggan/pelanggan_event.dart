part of 'pelanggan_bloc.dart';

sealed class PelangganEvent {}

class PelangganEventLoadList extends PelangganEvent {}

class PelangganEventSave extends PelangganEvent {
  final Pelanggan pelanggan;
  PelangganEventSave(this.pelanggan);
}

class PelangganEventUpdate extends PelangganEvent {
  final Pelanggan pelanggan;
  PelangganEventUpdate(this.pelanggan);
}

class PelangganEventDelete extends PelangganEvent {
  final int id;
  PelangganEventDelete(this.id);
}
