import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api.dart';
import '../../models/produk.dart';

part 'produk_event.dart';
part 'produk_state.dart';

class ProdukBloc extends Bloc<ProdukEvent, ProdukState> {
  ProdukBloc() : super(ProdukStateInitial()) {
    on<ProdukEventLoadList>((event, emit) async {
      try {
        emit(ProdukStateLoading());
        final response = await dio.get('/produk');
        emit(ProdukStateLoadedList(
          (response.data as List).map((e) => Produk.fromJson(e)).toList(),
        ));
      } catch (e) {
        emit(ProdukStateError(errorMessage(e)));
      }
    });

    on<ProdukEventSave>((event, emit) async {
      try {
        emit(ProdukStateLoading());
        await dio.post('/produk', data: event.produk.toJson());
        emit(ProdukStateSaved('Data berhasil disimpan'));
      } catch (e) {
        emit(ProdukStateError(errorMessage(e)));
      }
      add(ProdukEventLoadList());
    });
    on<ProdukEventUpdate>((event, emit) async {
      try {
        emit(ProdukStateLoading());
        await dio.put('/produk/${event.produk.id}', data: event.produk.toJson());
        emit(ProdukStateSaved('Data berhasil diperbarui'));
      } catch (e) {
        emit(ProdukStateError(errorMessage(e)));
      }
      add(ProdukEventLoadList());
    });
    on<ProdukEventDelete>((event, emit) async {
      try {
        emit(ProdukStateLoading());
        await dio.delete('/produk/${event.id}');
        emit(ProdukStateSaved('Data berhasil dihapus'));
      } catch (e) {
        emit(ProdukStateError(errorMessage(e)));
      }
      add(ProdukEventLoadList());
    });
  }
}
