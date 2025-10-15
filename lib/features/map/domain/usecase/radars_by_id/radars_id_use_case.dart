import 'package:anti_radar/features/map/domain/repository/map_repository.dart';

import '../../entity/radars_id/radars_id_entity.dart';

class RadarsIdUseCase {
  final MapRepository repository;

  RadarsIdUseCase(this.repository);

  Future<RadarsIdEntity> call({required int id}) {
    return repository.getRadarsId(id: id);
  }
}
