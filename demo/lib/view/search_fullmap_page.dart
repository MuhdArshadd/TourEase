import 'map_popup.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:TourEase/demo_data.dart';
import 'package:TourEase/demo_map.dart';
import 'package:flutter/material.dart';

class FullMapPage extends StatefulWidget {
  final String initialQuery;
  const FullMapPage({super.key, this.initialQuery = ''});
  @override
  _FullMapPageState createState() => _FullMapPageState();
}

class _FullMapPageState extends State<FullMapPage> {
  LatLng currentLocation = LatLng(
    3.68594,
    101.52253,
  ); // Testing location at UPSI
  Set<Marker> _attractionMarkers = {}; // Store attraction markers
  TextEditingController searchController = TextEditingController();
  bool _isLoading = false; // Loading state for map markers

  @override
  void initState() {
    super.initState();
    searchController.text = widget.initialQuery;
    fetchAndDisplayPlaces(widget.initialQuery);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> fetchAndDisplayPlaces(String prefix) async {
    setState(() {
      _isLoading = true; // Start loading for state data
    });

    try {
      final results = demoPlaces
          .where(
            (p) => p.name.toLowerCase().contains(prefix.trim().toLowerCase()),
          )
          .map((p) => [p.id, p.name, p.lat, p.lng]);

      // Debugging: Check how many results were found
      print('Results found: ${results.length}');

      {
        Set<Marker> newMarkers = {};
        _attractionMarkers
            .clear(); // Clear all existing markers before fetching new ones

        for (var row in results) {
          final String placeId = row[0].toString();
          final String placeName = row[1] as String;
          final double latitude = row[2] as double;
          final double longitude = row[3] as double;

          newMarkers.add(
            Marker(
              markerId: MarkerId(placeId),
              position: LatLng(latitude, longitude),
              infoWindow: InfoWindow(
                title: placeName,
                snippet: 'Lat: $latitude, Lng: $longitude',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MapPopupPage(placeId: placeId),
                    ),
                  );
                },
              ),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueRed,
              ),
            ),
          );
        }
        setState(() {
          _attractionMarkers = newMarkers; // Update your markers set here
        });
      }
    } catch (e) {
      print('Error fetching data from demo fixtures: $e'); // Log the error
    } finally {
      setState(() {
        _isLoading = false; // Stop loading for state data
      });
    }
  }

  Future<void> openGoogleMaps() async {
    final query = searchController.text.trim();
    final url = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': query.isEmpty
          ? '${currentLocation.latitude},${currentLocation.longitude}'
          : query,
    });
    await launchUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: searchController,
          decoration: InputDecoration(
            hintText: 'Search place...',
            suffixIcon: IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                fetchAndDisplayPlaces(searchController.text.trim());
              },
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          if (_isLoading)
            Center(
              child: CircularProgressIndicator(), // Loading indicator
            )
          else
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: currentLocation,
                zoom: 15,
              ),
              markers: _attractionMarkers,
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
            ),
          Positioned(
            bottom: 80,
            left: 10,
            right: 10,
            child: ElevatedButton(
              onPressed: () {
                openGoogleMaps();
              },
              child: Text("Open in Google Maps"),
            ),
          ),
        ],
      ),
    );
  }
}
