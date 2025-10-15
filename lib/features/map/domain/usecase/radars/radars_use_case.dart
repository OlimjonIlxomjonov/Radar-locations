import 'package:anti_radar/features/map/domain/entity/radars/radars_response.dart';
import 'package:anti_radar/features/map/domain/repository/map_repository.dart';

class RadarsUseCase {
  final MapRepository repository;

  RadarsUseCase(this.repository);

  Future<RadarsResponse> call() {
    return repository.getRadarsLocation();
  }
}
