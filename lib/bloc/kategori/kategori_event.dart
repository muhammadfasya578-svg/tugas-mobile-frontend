part of 'kategori_bloc.dart';

sealed class KategoriEvent {}

class KategoriEventLoadList extends KategoriEvent {}

class KategoriEventSave extends KategoriEvent {
  final Kategori kategori;
  KategoriEventSave(this.kategori);
}

class KategoriEventUpdate extends KategoriEvent {
  final Kategori kategori;
  KategoriEventUpdate(this.kategori);
}

class KategoriEventDelete extends KategoriEvent {
  final int id;
  KategoriEventDelete(this.id);
}
