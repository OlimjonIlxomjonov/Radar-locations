import 'dart:async';
import 'dart:ui';
import 'package:anti_radar/features/map/presentation/bloc/radars_by_id/radars_id_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../bloc/map_event.dart';
import '../bloc/radars_location_inside_location/radars_location_inside_screen_bloc.dart';
import '../bloc/radars_location_inside_location/radars_screen_location_screen_state.dart';
import '../widgets/controllers/map_controller.dart';
import '../widgets/controllers/meters_per_pixel.dart';
import '../widgets/radar_cluster.dart';
import '../widgets/radar_info.dart';
import '../widgets/user_marker.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  final MapControllers _controllers = MapControllers();
  double _currentZoom = 16.0;
  bool _isFollowing = false;
  bool _mapReady = false;
  LatLng? _mapCenter;

  @override
  void initState() {
    super.initState();
    _controllers.listenHeading(() => setState(() {}));
  }

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  Timer? _debounce;

  void _fetchRadars() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      try {
        final bounds = _mapController.camera.visibleBounds;

        final polygon = [
          [bounds.west, bounds.south],
          [bounds.west, bounds.north],
          [bounds.east, bounds.north],
          [bounds.east, bounds.south],
          [bounds.west, bounds.south],
        ];

        context.read<RadarsLocationInsideScreenBloc>().add(
          RadarsLocationInsideScreenEvent(polygon),
        );
      } catch (e) {
        debugPrint("Tried to fetch before map was ready: $e");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final markers = <Marker>[];

    // User marker
    if (_controllers.currentLocation != null) {
      markers.add(
        UserMarker(
          location: _controllers.currentLocation!,
          heading: _controllers.heading,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 35,
        title: const Text("UZB - Map"),
        centerTitle: true,
        foregroundColor: Colors.white,
        titleTextStyle: TextStyle(
          fontSize: 22,
          shadows: [
            BoxShadow(color: Colors.black38, blurRadius: 10, spreadRadius: 10),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: ClipRRect(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(15),
            bottomLeft: Radius.circular(15),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.01),
                    Colors.white.withValues(alpha: 0.01),
                  ],
                  radius: 0.2,
                ),
              ),
            ),
          ),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.only(bottom: 80),
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [Colors.black, Colors.green],
                radius: 2,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(50),
                bottomLeft: Radius.circular(50),
              ),
              child: BlocBuilder<
                RadarsLocationInsideScreenBloc,
                RadarsLocationInsideScreenState
              >(
                builder: (context, state) {
                  // Build user marker (keeps your existing UserMarker)
                  final userMarkers = <Marker>[];
                  if (_controllers.currentLocation != null) {
                    userMarkers.add(
                      UserMarker(
                        location: _controllers.currentLocation!,
                        heading: _controllers.heading,
                      ),
                    );
                  }

                  // Get radar list from state (empty list when not loaded)
                  final radarsList =
                      state is RadarsLocationInsideScreenLoaded
                          ? state.response.data
                          : <dynamic>[];

                  return FlutterMap(
                    mapController: _mapController,
                    options: MapOptions(
                      initialCenter: const LatLng(41.3111, 69.2797),
                      initialZoom: 16.0,
                      onMapReady: () {
                        setState(() {
                          _mapReady = true;
                          _currentZoom = _mapController.camera.zoom;
                          _mapCenter = _mapController.camera.center;
                        });
                        _fetchRadars();
                      },
                      onMapEvent: (event) {
                        if (event is MapEventMoveEnd ||
                            event is MapEventFlingAnimationEnd ||
                            event is MapEventMove) {
                          setState(() {
                            if (_mapReady) {
                              _currentZoom = _mapController.camera.zoom;
                              _mapCenter = _mapController.camera.center;
                            }
                          });
                          _fetchRadars();
                        }
                      },
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        subdomains: const ['a', 'b', 'c'],
                        userAgentPackageName: 'com.example.anti_radar',
                      ),

                      // <-- Radar cluster layer (client-side clustering) -->
                      RadarClusterLayer(
                        radars: radarsList,
                        mapController: _mapController,
                        disableClusteringAtZoom: 16,
                        // tweak if you want clusters to break earlier/later
                        onRadarTap: (id) {
                          context.read<RadarsIdBloc>().add(RadarsByIdEvent(id));
                          showElegantRadarBottomSheet(context);
                        },
                      ),

                      // Keep user marker layer (so user's location isn't clustered)
                      if (userMarkers.isNotEmpty)
                        MarkerLayer(markers: userMarkers),
                    ],
                  );
                },
              ),
            ),
          ),

          // Zoom controls
          Positioned(
            right: 12,
            top: MediaQuery.of(context).size.height * 0.28,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  width: 72,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.06),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Zoom in
                      InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () {
                          if (!_mapReady) return;
                          final zoom = _currentZoom + 1;
                          final center = _mapCenter ?? LatLng(41.3111, 69.2797);
                          _mapController.move(center, zoom);
                          setState(() => _currentZoom = zoom);
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(6),
                          child: Icon(Icons.add, size: 20, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Zoom out
                      InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () {
                          if (!_mapReady) return;
                          final zoom = _currentZoom - 1;
                          final center = _mapCenter ?? LatLng(41.3111, 69.2797);
                          _mapController.move(center, zoom);
                          setState(() => _currentZoom = zoom);
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(6),
                          child: Icon(
                            Icons.remove,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: () {
                          if (!_mapReady) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Map is not ready yet'),
                              ),
                            );
                            return;
                          }

                          final heading = _controllers.heading;
                          if (heading == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Compass data unavailable (emulator)',
                                ),
                              ),
                            );
                            return;
                          }
                          try {
                            final center =
                                _mapCenter ?? _mapController.camera.center;
                            _mapController.moveAndRotate(
                              center,
                              _currentZoom,
                              heading,
                            );
                          } catch (e) {
                            debugPrint('Rotate failed: $e');
                          }
                        },

                        child: Transform.rotate(
                          angle: (_controllers.heading ?? 0) * pi / 180,
                          child: const Icon(
                            Icons.navigation,
                            size: 20,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 12,
            top: MediaQuery.of(context).size.height * 0.44,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                prettyScale(_currentZoom, _mapCenter?.latitude ?? 41.3111),
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'follow',
            backgroundColor: _isFollowing ? Colors.red : Colors.blue,
            onPressed: () async {
              setState(() => _isFollowing = !_isFollowing);
              if (_isFollowing) {
                _controllers.startFollowingUser(
                  context: context,
                  onLocation: (loc) {
                    setState(() {});
                    _mapController.move(loc, _mapController.camera.zoom);
                  },
                );
                final loc = await _controllers.getCurrentLocation(context);
                if (loc != null) {
                  _mapController.move(loc, 14.0);
                  setState(() {});
                }
              } else {
                _controllers.stopFollowingUser();
              }
            },
            child: Icon(
              _isFollowing ? Icons.location_disabled : Icons.gps_fixed,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'locate',
            backgroundColor: Colors.green.withValues(alpha: 0.7),
            onPressed: () async {
              final loc = await _controllers.getCurrentLocation(context);
              if (loc != null) {
                _mapController.move(loc, 14.0);
                setState(() {});
              }
            },
            child: const Icon(Icons.location_on, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
