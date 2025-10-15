import 'package:anti_radar/features/map/domain/entity/radars/radars_response.dart';
import 'package:anti_radar/features/map/domain/entity/radars_id/radars_id_entity.dart';

import '../entity/radars_inside_screen/radars_location_inside_screen_response.dart';

abstract class MapRepository {
  Future<RadarsResponse> getRadarsLocation();

  Future<RadarsLocationInsideScreenResponse> getRadarsLocationInsideScreen({
    required List<List<double>> coord,
  });

  Future<RadarsIdEntity> getRadarsId({required int id});
}
