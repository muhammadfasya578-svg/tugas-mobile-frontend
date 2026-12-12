part of 'suplaer_bloc.dart';

sealed class SuplaerState {}

final class SuplaerStateInitial extends SuplaerState {}

final class SuplaerStateLoading extends SuplaerState {}

final class SuplaerStateLoadedList extends SuplaerState {
  final List<Suplaer> list;
  SuplaerStateLoadedList(this.list);
}

final class SuplaerStateSaved extends SuplaerState {
  final String message;
  SuplaerStateSaved(this.message);
}

final class SuplaerStateError extends SuplaerState {
  final String message;
  SuplaerStateError(this.message);
}
