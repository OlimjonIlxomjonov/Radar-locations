import 'dart:math';

double metersPerPixel(double zoom, double latitude) {
  final double equatorMeters = 2 * pi * 6378137;
  final num mapSize = 256 * pow(2, zoom);
  return equatorMeters * cos(latitude * pi / 180) / mapSize;
}

String prettyScale(double zoom, double latitude) {
  final mpp = metersPerPixel(zoom, latitude);
  final lengthMeters = mpp * 100;
  if (lengthMeters >= 1000) {
    return '${(lengthMeters / 1000).toStringAsFixed(2)} km';
  }
  return '${lengthMeters.round()} m';
}
