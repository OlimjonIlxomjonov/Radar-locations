import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class UserMarker extends Marker {
  UserMarker({required LatLng location, double? heading})
    : super(
        point: location,
        width: 55,
        height: 55,
        child: Transform.rotate(
          angle: ((heading ?? 0) * (math.pi / 180)),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(60),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: const Icon(Icons.navigation, size: 35, color: Colors.blue),
          ),
        ),
      );
}
