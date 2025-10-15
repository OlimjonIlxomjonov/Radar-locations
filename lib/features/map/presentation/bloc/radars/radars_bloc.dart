import 'package:anti_radar/features/map/domain/usecase/radars/radars_use_case.dart';
import 'package:anti_radar/features/map/presentation/bloc/map_event.dart';
import 'package:anti_radar/features/map/presentation/bloc/radars/radars_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RadarsBloc extends Bloc<MapEvents, RadarsState> {
  final RadarsUseCase useCase;

  RadarsBloc(this.useCase) : super(RadarsInitial()) {
    on<RadarsLocationEvent>((event, emit) async {
      emit(RadarsLoading());
      try {
        final response = await useCase.call();
        emit(RadarsLoaded(response));
      } catch (e) {
        emit(RadarsError(e.toString()));
      }
    });
  }
}
