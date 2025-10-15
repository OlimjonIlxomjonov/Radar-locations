import 'package:anti_radar/features/map/domain/entity/radars/radars_entiy.dart';

class RadarsModel extends RadarsEntity {
  RadarsModel({
    required super.id,
    required super.region,
    required super.district,
    required super.address,
    required super.type,
    required super.description,
    required super.lat,
    required super.lng,
    required super.createdAt,
  });

  factory RadarsModel.fromJson(Map<String, dynamic> json) {
    return RadarsModel(
      id: json['id'] as int,
      region: json['region'] as String,
      district: json['district'] as String,
      address: json['address'] as String,
      type: json['type'] as String,
      description: json['description'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      createdAt: json['created_at'] as String,
    );
  }
}
