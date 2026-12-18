import 'package:flutter/material.dart';

class LatLng {
  const LatLng(this.latitude, this.longitude);
  final double latitude, longitude;
}

class CameraPosition {
  const CameraPosition({required this.target, required this.zoom});
  final LatLng target;
  final double zoom;
}

class Placemark {
  const Placemark();
  String get administrativeArea => 'Perak';
  String get street => 'Jalan Universiti';
  String get locality => 'Tanjong Malim';
  String get postalCode => '35900';
}

Future<List<Placemark>> placemarkFromCoordinates(
  double lat,
  double lng,
) async => const [Placemark()];

class MarkerId {
  const MarkerId(this.value);
  final String value;
}

class InfoWindow {
  const InfoWindow({this.title, this.snippet, this.onTap});
  final String? title, snippet;
  final VoidCallback? onTap;
}

class BitmapDescriptor {
  static const hueRed = 0.0;
  static BitmapDescriptor defaultMarkerWithHue(double hue) =>
      BitmapDescriptor();
}

class Marker {
  const Marker({
    required this.markerId,
    required this.position,
    this.icon,
    this.infoWindow = const InfoWindow(),
    this.onTap,
  });
  final MarkerId markerId;
  final LatLng position;
  final BitmapDescriptor? icon;
  final InfoWindow infoWindow;
  final VoidCallback? onTap;
}

/// Uses the app's bundled map image and interactive sample locations.
class GoogleMap extends StatelessWidget {
  const GoogleMap({
    super.key,
    required this.initialCameraPosition,
    this.markers = const {},
    this.onTap,
    this.myLocationEnabled = false,
    this.myLocationButtonEnabled = false,
  });
  final CameraPosition initialCameraPosition;
  final Set<Marker> markers;
  final ValueChanged<LatLng>? onTap;
  final bool myLocationEnabled, myLocationButtonEnabled;

  static const _positions = [
    Alignment(-0.52, -0.36),
    Alignment(0.23, -0.55),
    Alignment(0.51, 0.27),
    Alignment(-0.35, 0.48),
    Alignment(0.05, -0.05),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: onTap == null
              ? null
              : (event) {
                  final box = context.findRenderObject() as RenderBox;
                  final x = event.localPosition.dx / box.size.width - 0.5;
                  final y = event.localPosition.dy / box.size.height - 0.5;
                  final target = initialCameraPosition.target;
                  onTap!(
                    LatLng(
                      target.latitude - y * 0.03,
                      target.longitude + x * 0.03,
                    ),
                  );
                },
          child: Image.asset('assets/map_example.png', fit: BoxFit.cover),
        ),
        for (final (index, marker) in markers.indexed)
          Align(
            alignment: onTap == null
                ? _positions[index % _positions.length]
                : Alignment(
                    (marker.position.longitude -
                            initialCameraPosition.target.longitude) /
                        0.015,
                    (initialCameraPosition.target.latitude -
                            marker.position.latitude) /
                        0.015,
                  ),
            child: Material(
              color: Colors.white,
              shape: const CircleBorder(),
              elevation: 2,
              child: IconButton(
                tooltip: marker.infoWindow.title ?? 'Pinned location',
                onPressed:
                    marker.infoWindow.onTap ??
                    marker.onTap ??
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            marker.infoWindow.title ?? 'Pinned location',
                          ),
                        ),
                      );
                    },
                icon: const Icon(Icons.location_on, color: Color(0xffe80000)),
              ),
            ),
          ),
        const Positioned(
          bottom: 5,
          right: 6,
          child: ColoredBox(
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('Sample map', style: TextStyle(fontSize: 10)),
            ),
          ),
        ),
      ],
    );
  }
}
