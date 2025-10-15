import 'package:anti_radar/features/map/domain/entity/radars_inside_screen/radars_location_inside_screen.dart';

class RadarsLocationInsideScreenModel extends RadarsLocationInsideScreenEntity {
  RadarsLocationInsideScreenModel({
    required super.id,
    required super.lat,
    required super.lng,
  });

  factory RadarsLocationInsideScreenModel.fromJson(Map<String, dynamic> json) {
    return RadarsLocationInsideScreenModel(
      id: json['id'] as int,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }
}
