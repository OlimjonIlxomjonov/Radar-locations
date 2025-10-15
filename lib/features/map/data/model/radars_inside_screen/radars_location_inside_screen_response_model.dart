import 'package:anti_radar/features/map/data/model/radars_inside_screen/radars_location_inside_screen_model.dart';

import '../../../domain/entity/radars_inside_screen/radars_location_inside_screen_response.dart';

class RadarsLocationInsideScreenResponseModel
    extends RadarsLocationInsideScreenResponse {
  RadarsLocationInsideScreenResponseModel({required super.data});

  factory RadarsLocationInsideScreenResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return RadarsLocationInsideScreenResponseModel(
      data:
          (json['data'] as List)
              .map((e) => RadarsLocationInsideScreenModel.fromJson(e))
              .toList(),
    );
  }
}
