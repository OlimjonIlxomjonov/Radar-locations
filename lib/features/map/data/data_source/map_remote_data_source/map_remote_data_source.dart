import 'package:anti_radar/core/commons/constants/api_urls/api_urls.dart';
import 'package:anti_radar/core/network/dio_client.dart';
import 'package:anti_radar/core/utils/logger/logger.dart';
import 'package:anti_radar/features/map/data/model/radars/radars_response_model.dart';
import 'package:anti_radar/features/map/data/model/radars_by_id/radars_id_model.dart';
import 'package:anti_radar/features/map/data/model/radars_inside_screen/radars_location_inside_screen_response_model.dart';

import '../map_remote_data_source_impl/map_remote_data_source_impl.dart';

class MapRemoteDataSourceImpl implements MapRemoteDataSource {
  final DioClient dioClient = DioClient();

  @override
  Future<RadarsResponseModel> fetchRadarsLocation() async {
    try {
      final response = await dioClient.post(ApiUrls.radarsLocation);
      if (response.statusCode == 200 || response.statusCode == 201) {
        logger.i('Successfully get: ${response.data}');
        return RadarsResponseModel.fromJson(response.data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      logger.e('Error: $e');
      rethrow;
    }
  }

  @override
  Future<RadarsLocationInsideScreenResponseModel>
  fetchRadarsLocationInsideScreen({required List<List<double>> coord}) async {
    try {
      final response = await dioClient.post(
        ApiUrls.radarsLocationInsideScreen,
        data: {'coordinates': coord},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        logger.i('Successfully get: ${response.data}');
        return RadarsLocationInsideScreenResponseModel.fromJson(response.data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      logger.e('Error: $e');
      rethrow;
    }
  }

  @override
  Future<RadarsIdModel> fetchRadarsById({required int id}) async {
    try {
      final response = await dioClient.get("${ApiUrls.radarsById}$id/show");
      if (response.statusCode == 200 || response.statusCode == 201) {
        logger.i('Successfully get: ${response.data}');
        return RadarsIdModel.fromJson(response.data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      logger.e('Error: $e');
      rethrow;
    }
  }
}
