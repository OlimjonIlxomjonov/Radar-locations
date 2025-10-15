import 'package:anti_radar/features/map/domain/usecase/radars_location_inside_screen/radars_location_inside_screen_use_case.dart';
import 'package:anti_radar/features/map/presentation/bloc/map_event.dart';
import 'package:anti_radar/features/map/presentation/bloc/radars_location_inside_location/radars_screen_location_screen_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RadarsLocationInsideScreenBloc
    extends Bloc<MapEvents, RadarsLocationInsideScreenState> {
  final RadarsLocationInsideScreenUseCase useCase;

  RadarsLocationInsideScreenBloc(this.useCase)
    : super(RadarsLocationInsideScreenInitial()) {
    on<RadarsLocationInsideScreenEvent>((event, emit) async {
      try {
        final response = await useCase.call(coord: event.coord);
        emit(RadarsLocationInsideScreenLoaded(response));
      } catch (e) {
        emit(RadarsLocationInsideScreenError(e.toString()));
      }
    });
  }
}
