class RadarsEntity {
  final int id;
  final String region;
  final String district;
  final String address;
  final String type;
  final String description;
  final double lat;
  final double lng;
  final String createdAt;

  RadarsEntity({
    required this.id,
    required this.region,
    required this.district,
    required this.address,
    required this.type,
    required this.description,
    required this.lat,
    required this.lng,
    required this.createdAt,
  });
}
