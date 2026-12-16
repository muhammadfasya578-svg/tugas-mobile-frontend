part of 'suplaer_bloc.dart';

sealed class SuplaerEvent {}

class SuplaerEventLoadList extends SuplaerEvent {}

class SuplaerEventSave extends SuplaerEvent {
  final Suplaer suplaer;
  SuplaerEventSave(this.suplaer);
}

class SuplaerEventUpdate extends SuplaerEvent {
  final Suplaer suplaer;
  SuplaerEventUpdate(this.suplaer);
}

class SuplaerEventDelete extends SuplaerEvent {
  final int id;
  SuplaerEventDelete(this.id);
}
