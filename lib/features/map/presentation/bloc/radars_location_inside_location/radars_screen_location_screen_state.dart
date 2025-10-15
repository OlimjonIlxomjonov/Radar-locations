import 'package:anti_radar/features/map/domain/entity/radars_inside_screen/radars_location_inside_screen_response.dart';

class RadarsLocationInsideScreenState {
  RadarsLocationInsideScreenState();
}

class RadarsLocationInsideScreenInitial
    extends RadarsLocationInsideScreenState {}

class RadarsLocationInsideScreenLoading
    extends RadarsLocationInsideScreenState {}

class RadarsLocationInsideScreenLoaded extends RadarsLocationInsideScreenState {
  final RadarsLocationInsideScreenResponse response;

  RadarsLocationInsideScreenLoaded(this.response);
}

class RadarsLocationInsideScreenError extends RadarsLocationInsideScreenState {
  final String message;

  RadarsLocationInsideScreenError(this.message);
}
