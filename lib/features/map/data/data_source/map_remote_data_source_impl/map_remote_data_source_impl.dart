import 'package:anti_radar/features/map/data/model/radars/radars_response_model.dart';
import 'package:anti_radar/features/map/data/model/radars_by_id/radars_id_model.dart';
import 'package:anti_radar/features/map/data/model/radars_inside_screen/radars_location_inside_screen_response_model.dart';

abstract class MapRemoteDataSource {
  Future<RadarsResponseModel> fetchRadarsLocation();

  Future<RadarsLocationInsideScreenResponseModel>
  fetchRadarsLocationInsideScreen({required List<List<double>> coord});

  Future<RadarsIdModel> fetchRadarsById({required int id});
}
