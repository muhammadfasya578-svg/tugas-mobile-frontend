import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api.dart';
import '../../models/kategori.dart';

part 'kategori_event.dart';
part 'kategori_state.dart';

class KategoriBloc extends Bloc<KategoriEvent, KategoriState> {
  KategoriBloc() : super(KategoriStateInitial()) {
    on<KategoriEventLoadList>((event, emit) async {
      try {
        emit(KategoriStateLoading());
        final response = await dio.get('/kategori');
        emit(KategoriStateLoadedList(
          (response.data as List).map((e) => Kategori.fromJson(e)).toList(),
        ));
      } catch (e) {
        emit(KategoriStateError(errorMessage(e)));
      }
    });

    on<KategoriEventSave>((event, emit) async {
      try {
        emit(KategoriStateLoading());
        await dio.post('/kategori', data: event.kategori.toJson());
        emit(KategoriStateSaved('Data berhasil disimpan'));
      } catch (e) {
        emit(KategoriStateError(errorMessage(e)));
      }
      add(KategoriEventLoadList());
    });
    on<KategoriEventUpdate>((event, emit) async {
      try {
        emit(KategoriStateLoading());
        await dio.put('/kategori/${event.kategori.id}', data: event.kategori.toJson());
        emit(KategoriStateSaved('Data berhasil diperbarui'));
      } catch (e) {
        emit(KategoriStateError(errorMessage(e)));
      }
      add(KategoriEventLoadList());
    });
    on<KategoriEventDelete>((event, emit) async {
      try {
        emit(KategoriStateLoading());
        await dio.delete('/kategori/${event.id}');
        emit(KategoriStateSaved('Data berhasil dihapus'));
      } catch (e) {
        emit(KategoriStateError(errorMessage(e)));
      }
      add(KategoriEventLoadList());
    });
  }
}
