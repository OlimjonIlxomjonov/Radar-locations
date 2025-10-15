import 'package:anti_radar/features/map/domain/entity/radars/radars_response.dart';
import 'package:anti_radar/features/map/domain/entity/radars_id/radars_id_entity.dart';
import 'package:anti_radar/features/map/domain/entity/radars_inside_screen/radars_location_inside_screen_response.dart';

import '../../domain/repository/map_repository.dart';
import '../data_source/map_remote_data_source_impl/map_remote_data_source_impl.dart';

class MapRepoImpl implements MapRepository {
  final MapRemoteDataSource remoteDataSource;

  MapRepoImpl(this.remoteDataSource);

  @override
  Future<RadarsResponse> getRadarsLocation() {
    return remoteDataSource.fetchRadarsLocation();
  }

  @override
  Future<RadarsLocationInsideScreenResponse> getRadarsLocationInsideScreen({
    required List<List<double>> coord,
  }) {
    return remoteDataSource.fetchRadarsLocationInsideScreen(coord: coord);
  }

  @override
  Future<RadarsIdEntity> getRadarsId({required int id}) {
    return remoteDataSource.fetchRadarsById(id: id);
  }
}
