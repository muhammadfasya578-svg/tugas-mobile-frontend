import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api.dart';
import '../../models/transaksi.dart';

part 'transaksi_event.dart';
part 'transaksi_state.dart';

class TransaksiBloc extends Bloc<TransaksiEvent, TransaksiState> {
  TransaksiBloc() : super(TransaksiStateInitial()) {
    on<TransaksiEventLoadList>((event, emit) async {
      try {
        emit(TransaksiStateLoading());
        final response = await dio.get('/transaksi');
        emit(TransaksiStateLoadedList(
          (response.data as List).map((e) => Transaksi.fromJson(e)).toList(),
        ));
      } catch (e) {
        emit(TransaksiStateError(errorMessage(e)));
      }
    });

    on<TransaksiEventSave>((event, emit) async {
      try {
        emit(TransaksiStateLoading());
        await dio.post('/transaksi', data: event.transaksi.toJson());
        emit(TransaksiStateSaved('Data berhasil disimpan'));
      } catch (e) {
        emit(TransaksiStateError(errorMessage(e)));
      }
      add(TransaksiEventLoadList());
    });
    on<TransaksiEventUpdate>((event, emit) async {
      try {
        emit(TransaksiStateLoading());
        await dio.put('/transaksi/${event.transaksi.id}', data: event.transaksi.toJson());
        emit(TransaksiStateSaved('Data berhasil diperbarui'));
      } catch (e) {
        emit(TransaksiStateError(errorMessage(e)));
      }
      add(TransaksiEventLoadList());
    });
    on<TransaksiEventDelete>((event, emit) async {
      try {
        emit(TransaksiStateLoading());
        await dio.delete('/transaksi/${event.id}');
        emit(TransaksiStateSaved('Data berhasil dihapus'));
      } catch (e) {
        emit(TransaksiStateError(errorMessage(e)));
      }
      add(TransaksiEventLoadList());
    });
  }
}
