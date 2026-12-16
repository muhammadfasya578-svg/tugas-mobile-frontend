import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api.dart';
import '../../models/suplaer.dart';

part 'suplaer_event.dart';
part 'suplaer_state.dart';

class SuplaerBloc extends Bloc<SuplaerEvent, SuplaerState> {
  SuplaerBloc() : super(SuplaerStateInitial()) {
    on<SuplaerEventLoadList>((event, emit) async {
      try {
        emit(SuplaerStateLoading());
        final response = await dio.get('/suplaer');
        emit(SuplaerStateLoadedList(
          (response.data as List).map((e) => Suplaer.fromJson(e)).toList(),
        ));
      } catch (e) {
        emit(SuplaerStateError(errorMessage(e)));
      }
    });

    on<SuplaerEventSave>((event, emit) async {
      try {
        emit(SuplaerStateLoading());
        await dio.post('/suplaer', data: event.suplaer.toJson());
        emit(SuplaerStateSaved('Data berhasil disimpan'));
      } catch (e) {
        emit(SuplaerStateError(errorMessage(e)));
      }
      add(SuplaerEventLoadList());
    });
    on<SuplaerEventUpdate>((event, emit) async {
      try {
        emit(SuplaerStateLoading());
        await dio.put('/suplaer/${event.suplaer.id}', data: event.suplaer.toJson());
        emit(SuplaerStateSaved('Data berhasil diperbarui'));
      } catch (e) {
        emit(SuplaerStateError(errorMessage(e)));
      }
      add(SuplaerEventLoadList());
    });
    on<SuplaerEventDelete>((event, emit) async {
      try {
        emit(SuplaerStateLoading());
        await dio.delete('/suplaer/${event.id}');
        emit(SuplaerStateSaved('Data berhasil dihapus'));
      } catch (e) {
        emit(SuplaerStateError(errorMessage(e)));
      }
      add(SuplaerEventLoadList());
    });
  }
}
