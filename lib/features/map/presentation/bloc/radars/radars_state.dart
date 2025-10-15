import 'package:anti_radar/features/map/domain/entity/radars/radars_response.dart';

class RadarsState {
  RadarsState();
}

class RadarsInitial extends RadarsState {}

class RadarsLoading extends RadarsState {}

class RadarsLoaded extends RadarsState {
  final RadarsResponse response;

  RadarsLoaded(this.response);
}

class RadarsError extends RadarsState {
  final String message;

  RadarsError(this.message);
}
