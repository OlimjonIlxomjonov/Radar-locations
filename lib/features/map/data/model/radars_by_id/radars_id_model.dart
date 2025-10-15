import 'package:anti_radar/features/map/domain/entity/radars_id/radars_id_entity.dart';

class RadarsIdModel extends RadarsIdEntity {
  RadarsIdModel({
    required super.id,
    required super.lat,
    required super.lng,
    required super.description,
    required super.regionName,
    required super.address,
  });

  factory RadarsIdModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return RadarsIdModel(
      id: data['id'],
      lat: (data['lat'] as num).toDouble(),
      lng: (data['lng'] as num).toDouble(),
      regionName: data['region_name'],
      address: data['address'],
      description: data['description'],
    );
  }
}
