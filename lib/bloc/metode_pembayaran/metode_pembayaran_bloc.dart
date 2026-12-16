import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api.dart';
import '../../models/metode_pembayaran.dart';

part 'metode_pembayaran_event.dart';
part 'metode_pembayaran_state.dart';

class MetodePembayaranBloc extends Bloc<MetodePembayaranEvent, MetodePembayaranState> {
  MetodePembayaranBloc() : super(MetodePembayaranStateInitial()) {
    on<MetodePembayaranEventLoadList>((event, emit) async {
      try {
        emit(MetodePembayaranStateLoading());
        final response = await dio.get('/metode-pembayaran');
        emit(MetodePembayaranStateLoadedList(
          (response.data as List).map((e) => MetodePembayaran.fromJson(e)).toList(),
        ));
      } catch (e) {
        emit(MetodePembayaranStateError(errorMessage(e)));
      }
    });

    on<MetodePembayaranEventSave>((event, emit) async {
      try {
        emit(MetodePembayaranStateLoading());
        await dio.post('/metode-pembayaran', data: event.metodePembayaran.toJson());
        emit(MetodePembayaranStateSaved('Data berhasil disimpan'));
      } catch (e) {
        emit(MetodePembayaranStateError(errorMessage(e)));
      }
      add(MetodePembayaranEventLoadList());
    });
    on<MetodePembayaranEventUpdate>((event, emit) async {
      try {
        emit(MetodePembayaranStateLoading());
        await dio.put('/metode-pembayaran/${event.metodePembayaran.id}', data: event.metodePembayaran.toJson());
        emit(MetodePembayaranStateSaved('Data berhasil diperbarui'));
      } catch (e) {
        emit(MetodePembayaranStateError(errorMessage(e)));
      }
      add(MetodePembayaranEventLoadList());
    });
    on<MetodePembayaranEventDelete>((event, emit) async {
      try {
        emit(MetodePembayaranStateLoading());
        await dio.delete('/metode-pembayaran/${event.id}');
        emit(MetodePembayaranStateSaved('Data berhasil dihapus'));
      } catch (e) {
        emit(MetodePembayaranStateError(errorMessage(e)));
      }
      add(MetodePembayaranEventLoadList());
    });
  }
}
