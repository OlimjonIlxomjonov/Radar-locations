import 'package:anti_radar/features/map/data/model/radars/radars_model.dart';
import 'package:anti_radar/features/map/domain/entity/radars/radars_response.dart';

class RadarsResponseModel extends RadarsResponse {
  RadarsResponseModel({required super.data});

  factory RadarsResponseModel.fromJson(Map<String, dynamic> json) {
    return RadarsResponseModel(
      data:
          (json['data'])
              .map((e) => RadarsModel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }
}
