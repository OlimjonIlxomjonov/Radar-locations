import 'package:anti_radar/features/map/domain/entity/radars_inside_screen/radars_location_inside_screen_response.dart';
import 'package:anti_radar/features/map/domain/repository/map_repository.dart';

class RadarsLocationInsideScreenUseCase {
  final MapRepository repository;

  RadarsLocationInsideScreenUseCase(this.repository);

  Future<RadarsLocationInsideScreenResponse> call({
    required List<List<double>> coord,
  }) {
    return repository.getRadarsLocationInsideScreen(coord: coord);
  }
}
