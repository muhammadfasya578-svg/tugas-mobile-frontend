import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api.dart';
import '../../models/pelanggan.dart';

part 'pelanggan_event.dart';
part 'pelanggan_state.dart';

class PelangganBloc extends Bloc<PelangganEvent, PelangganState> {
  PelangganBloc() : super(PelangganStateInitial()) {
    on<PelangganEventLoadList>((event, emit) async {
      try {
        emit(PelangganStateLoading());
        final response = await dio.get('/pelanggan');
        emit(PelangganStateLoadedList(
          (response.data as List).map((e) => Pelanggan.fromJson(e)).toList(),
        ));
      } catch (e) {
        emit(PelangganStateError(errorMessage(e)));
      }
    });

    on<PelangganEventSave>((event, emit) async {
      try {
        emit(PelangganStateLoading());
        await dio.post('/pelanggan', data: event.pelanggan.toJson());
        emit(PelangganStateSaved('Data berhasil disimpan'));
      } catch (e) {
        emit(PelangganStateError(errorMessage(e)));
      }
      add(PelangganEventLoadList());
    });

    on<PelangganEventUpdate>((event, emit) async {
      try {
        emit(PelangganStateLoading());
        await dio.put('/pelanggan/${event.pelanggan.id}', data: event.pelanggan.toJson());
        emit(PelangganStateSaved('Data berhasil diperbarui'));
      } catch (e) {
        emit(PelangganStateError(errorMessage(e)));
      }
      add(PelangganEventLoadList());
    });

    on<PelangganEventDelete>((event, emit) async {
      try {
        emit(PelangganStateLoading());
        await dio.delete('/pelanggan/${event.id}');
        emit(PelangganStateSaved('Data berhasil dihapus'));
      } catch (e) {
        emit(PelangganStateError(errorMessage(e)));
      }
      add(PelangganEventLoadList());
    });
  }
}
