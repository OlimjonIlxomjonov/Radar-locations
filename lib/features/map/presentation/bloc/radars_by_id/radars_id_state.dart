import '../../../domain/entity/radars_id/radars_id_entity.dart';

class RadarsIdState {
  RadarsIdState();
}

class RadarsIdInitial extends RadarsIdState {}

class RadarsIdLoading extends RadarsIdState {}

class RadarsIdLoaded extends RadarsIdState {
  final RadarsIdEntity entity;

  RadarsIdLoaded(this.entity);
}

class RadarsIdError extends RadarsIdState {
  final String message;

  RadarsIdError(this.message);
}
