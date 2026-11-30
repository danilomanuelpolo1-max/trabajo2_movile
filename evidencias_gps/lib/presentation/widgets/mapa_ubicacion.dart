import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapaUbicacion extends StatefulWidget {
  final double latitud;
  final double longitud;
  final double altura;

  const MapaUbicacion({
    super.key,
    required this.latitud,
    required this.longitud,
    this.altura = 220,
  });

  @override
  State<MapaUbicacion> createState() => _MapaUbicacionState();
}

class _MapaUbicacionState extends State<MapaUbicacion> {
  final MapController _mapController = MapController();

  @override
  void didUpdateWidget(covariant MapaUbicacion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.latitud != widget.latitud || oldWidget.longitud != widget.longitud) {
      _mapController.move(LatLng(widget.latitud, widget.longitud), 16);
    }
  }

  @override
  Widget build(BuildContext context) {
    final LatLng punto = LatLng(widget.latitud, widget.longitud);

    return SizedBox(
      height: widget.altura,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: punto,
            initialZoom: 16,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.evidencias_gps',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: punto,
                  width: 48,
                  height: 48,
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 42,
                  ),
                ),
              ],
            ),
            RichAttributionWidget(
              attributions: [
                TextSourceAttribution('© OpenStreetMap contributors'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
