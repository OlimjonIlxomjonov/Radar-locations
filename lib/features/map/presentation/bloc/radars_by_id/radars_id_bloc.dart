import 'package:anti_radar/features/map/domain/usecase/radars_by_id/radars_id_use_case.dart';
import 'package:anti_radar/features/map/presentation/bloc/map_event.dart';
import 'package:anti_radar/features/map/presentation/bloc/radars_by_id/radars_id_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RadarsIdBloc extends Bloc<MapEvents, RadarsIdState> {
  final RadarsIdUseCase useCase;

  RadarsIdBloc(this.useCase) : super(RadarsIdInitial()) {
    on<RadarsByIdEvent>((event, emit) async {
      emit(RadarsIdLoading());
      try {
        final entity = await useCase.call(id: event.id);
        emit(RadarsIdLoaded(entity));
      } catch (e) {
        emit(RadarsIdError(e.toString()));
      }
    });
  }
}
