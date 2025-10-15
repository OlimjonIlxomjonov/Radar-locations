import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class MapControllers {
  StreamSubscription<Position>? positionStreamSub;
  StreamSubscription? headingStreamSub;

  double? heading;
  LatLng? currentLocation;

  Future<bool> ensurePermission(BuildContext context) async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }
    if (permission == LocationPermission.deniedForever) return false;

    return true;
  }

  void listenHeading(VoidCallback update) {
    headingStreamSub = FlutterCompass.events?.listen((event) {
      if (event.heading != null) {
        heading = event.heading;
        update();
      }
    });
  }

  Future<LatLng?> getCurrentLocation(BuildContext context) async {
    final ok = await ensurePermission(context);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Location permission denied or service disabled'),
        ),
      );
      return null;
    }

    final pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    currentLocation = LatLng(pos.latitude, pos.longitude);
    return currentLocation;
  }

  void startFollowingUser({
    required BuildContext context,
    required Function(LatLng) onLocation,
  }) async {
    final ok = await ensurePermission(context);
    if (!ok) return;

    positionStreamSub?.cancel();

    positionStreamSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 5,
      ),
    ).listen((Position pos) {
      final newLoc = LatLng(pos.latitude, pos.longitude);
      currentLocation = newLoc;
      onLocation(newLoc);
    });
  }

  void stopFollowingUser() {
    positionStreamSub?.cancel();
    positionStreamSub = null;
  }

  void dispose() {
    positionStreamSub?.cancel();
    headingStreamSub?.cancel();
  }
}
