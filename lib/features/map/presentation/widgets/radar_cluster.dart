import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:latlong2/latlong.dart';

class RadarClusterLayer extends StatelessWidget {
  final List<dynamic> radars;
  final MapController mapController;
  final void Function(int id) onRadarTap;

  final int disableClusteringAtZoom;
  final int maxClusterRadius;

  const RadarClusterLayer({
    super.key,
    required this.radars,
    required this.mapController,
    required this.onRadarTap,
    this.disableClusteringAtZoom = 16,
    this.maxClusterRadius = 80,
  });

  @override
  Widget build(BuildContext context) {
    final markers =
        radars.map<Marker>((r) {
          final lat = (r is Map ? r['lat'] : r.lat) as double;
          final lng = (r is Map ? r['lng'] : r.lng) as double;
          final id = (r is Map ? r['id'] : r.id) as int;

          return Marker(
            point: LatLng(lat, lng),
            width: 40,
            height: 40,
            child: GestureDetector(
              onTap: () => onRadarTap(id),
              child: const Icon(Icons.radar, color: Colors.red, size: 30),
            ),
          );
        }).toList();

    return MarkerClusterLayerWidget(
      options: MarkerClusterLayerOptions(
        builder: (context, clusterMarkers) {
          return Container(
            alignment: Alignment.center,
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.9),
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
            ),
            child: Text(
              '${clusterMarkers.length}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
        markers: markers,
        maxClusterRadius: maxClusterRadius,
        disableClusteringAtZoom: disableClusteringAtZoom,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(40),
        onClusterTap: (cluster) {
          try {
            final bounds = cluster.bounds;
            final center = bounds.center;
            final currentZoom = mapController.camera.zoom;
            final newZoom = (currentZoom + 2).clamp(0.0, 22.0);
            mapController.move(center, newZoom);
          } catch (e) {}
        },
        zoomToBoundsOnClick: false,
        centerMarkerOnClick: true,
      ),
    );
  }
}
