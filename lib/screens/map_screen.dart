import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class MapScreen extends StatefulWidget {
@override
_MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _controller;
  final LatLng _initialPosition = LatLng(23.98594972812608, 90.3815272461588);
  final LatLng _destination = LatLng(23.8103, 90.4125);
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  final String _apiKey = "YOUR_GOOGLE_MAPS_API_KEY";

  @override
  void initState() {
    super.initState();
    _fetchTrafficData();
  }

  Future<void> _fetchTrafficData() async {
    String url = "https://maps.googleapis.com/maps/api/directions/json?origin=${_initialPosition.latitude},${_initialPosition.longitude}&destination=${_destination.latitude},${_destination.longitude}&key=$_apiKey&traffic_model=best_guess&departure_time=now";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data["routes"].isNotEmpty) {
        _evaluateTraffic(data);
      }
    }
  }

  void _evaluateTraffic(Map<String, dynamic> data) {
    int trafficLevel = data["routes"][0]["legs"][0]["duration_in_traffic"]["value"];
    setState(() {
      _markers.clear();
      _polylines.clear();
    });

    if (trafficLevel > 1800) { // Heavy traffic (above 30 minutes)
      _addTrafficMarkers(5, Colors.red);
    } else if (trafficLevel > 900) { // Light traffic (15-30 minutes)
      _addTrafficMarkers(3, Colors.orange);
    } else { // No traffic (under 15 minutes)
      _addClearRoute();
    }
  }

  void _addTrafficMarkers(int count, Color color) async {
    List<Marker> newMarkers = [];
    for (int i = 0; i < count; i++) {
      double latOffset = i * 0.001;
      double lngOffset = i * 0.001;

      newMarkers.add(
        Marker(
          markerId: MarkerId("traffic_marker_$i"),
          position: LatLng(_initialPosition.latitude + latOffset, _initialPosition.longitude + lngOffset),
          icon: await BitmapDescriptor.fromAssetImage(
            ImageConfiguration(size: Size(48, 48)),
            color == Colors.red ? "assets/red_marker.png" : "assets/orange_marker.png",
          ),
          infoWindow: InfoWindow(
            title: color == Colors.red ? "Heavy Traffic" : "Light Traffic",
            snippet: "Traffic congestion detected",
          ),
        ),
      );
    }
    setState(() {
      _markers.addAll(newMarkers);
    });
  }

  void _addClearRoute() {
    setState(() {
      _polylines.add(
        Polyline(
          polylineId: PolylineId("clear_route"),
          color: Colors.green,
          width: 5,
          points: [
            _initialPosition,
            _destination,
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Google Maps Traffic Layer")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _initialPosition,
          zoom: 14,
        ),
        trafficEnabled: true,
        markers: _markers,
        polylines: _polylines,
        onMapCreated: (GoogleMapController controller) {
          setState(() {
            _controller = controller;
          });
        },
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: MapScreen(),
  ));
}


/*class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _controller;
  final LatLng _initialPosition = LatLng(23.98594972812608, 90.3815272461588);
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  final String _apiKey = "AIzaSyBsPxSFf2or6oZnbq7urgrxlakTiVqTmjQ";

  @override
  void initState() {
    super.initState();
    _fetchTrafficData();
  }

  Future<void> _fetchTrafficData() async {
    String url = "https://maps.googleapis.com/maps/api/directions/json?origin=${_initialPosition.latitude},${_initialPosition.longitude}&destination=23.8103,90.4125&key=$_apiKey&traffic_model=best_guess&departure_time=now";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data["routes"].isNotEmpty) {
        _evaluateTraffic(data);
      }
    }
  }

  void _evaluateTraffic(Map<String, dynamic> data) {
    int trafficLevel = data["routes"][0]["legs"][0]["duration_in_traffic"]["value"];
    _markers.clear();
    _polylines.clear();

    if (trafficLevel > 1800) { // Heavy traffic (above 30 minutes)
      _addTrafficMarkers(5, Colors.red);
    } else if (trafficLevel > 900) { // Light traffic (15-30 minutes)
      _addTrafficMarkers(3, Colors.orange);
    } else { // No traffic (under 15 minutes)
      _addClearRoute();
    }
  }

  void _addTrafficMarkers(int count, Color color) {
    for (int i = 0; i < count; i++) {
      // Adjust marker positions slightly in a direction (north-east)
      double latOffset = i * 0.001;  // Adjust to space out markers
      double lngOffset = i * 0.001;

      _markers.add(
        Marker(
          markerId: MarkerId("traffic_marker_$i"),
          position: LatLng(_initialPosition.latitude + latOffset, _initialPosition.longitude + lngOffset),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            color == Colors.red ? BitmapDescriptor.hueRed : BitmapDescriptor.hueOrange,
          ),
          infoWindow: InfoWindow(
            title: color == Colors.red ? "Heavy Traffic" : "Light Traffic",
            snippet: "Traffic congestion detected",
          ),
        ),
      );
    }
    setState(() {});
  }

  void _addClearRoute() {
    _polylines.add(
      Polyline(
        polylineId: PolylineId("clear_route"),
        color: Colors.green,
        width: 20,
        points: [
          _initialPosition,
          LatLng(23.8103, 90.4125), // Example destination point
        ],
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Google Maps Traffic Layer")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _initialPosition,
          zoom: 14,
        ),
        trafficEnabled: true,
        markers: _markers,

        polylines: _polylines,
        onMapCreated: (GoogleMapController controller) {
          _controller = controller;
        },
      ),
    );
  }
}*/



// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class MapScreen extends StatefulWidget {
//   @override
//   _MapScreenState createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   GoogleMapController? _controller;
//   final LatLng _initialPosition = LatLng(23.98594972812608, 90.3815272461588);
//   final Set<Marker> _markers = {};
//   final Set<Polyline> _polylines = {};
//   final String _apiKey = "AIzaSyBsPxSFf2or6oZnbq7urgrxlakTiVqTmjQ";
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchTrafficData();
//   }
//
//   Future<void> _fetchTrafficData() async {
//     String url = "https://maps.googleapis.com/maps/api/directions/json?origin=${_initialPosition.latitude},${_initialPosition.longitude}&destination=23.8103,90.4125&key=$_apiKey&traffic_model=best_guess&departure_time=now";
//
//     final response = await http.get(Uri.parse(url));
//
//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       if (data["routes"].isNotEmpty) {
//         _evaluateTraffic(data);
//       }
//     }
//   }
//
//   void _evaluateTraffic(Map<String, dynamic> data) {
//     int trafficLevel = data["routes"][0]["legs"][0]["duration_in_traffic"]["value"];
//     _markers.clear();
//     _polylines.clear();
//
//     if (trafficLevel > 1800) { // Heavy traffic (above 30 minutes)
//       _addTrafficMarkers(5, Colors.red);
//     } else if (trafficLevel > 900) { // Light traffic (15-30 minutes)
//       _addTrafficMarkers(3, Colors.orange);
//     } else { // No traffic (under 15 minutes)
//       _addClearRoute();
//     }
//   }
//
//   void _addTrafficMarkers(int count, Color color) {
//     for (int i = 0; i < count; i++) {
//       _markers.add(
//         Marker(
//           markerId: MarkerId("traffic_marker_$i"),
//           position: LatLng(_initialPosition.latitude + (i * 0.001), _initialPosition.longitude + (i * 0.001)),
//           icon: BitmapDescriptor.defaultMarkerWithHue(
//             color == Colors.red ? BitmapDescriptor.hueRed : BitmapDescriptor.hueOrange,
//           ),
//           infoWindow: InfoWindow(
//             title: color == Colors.red ? "Heavy Traffic" : "Light Traffic",
//             snippet: "Traffic congestion detected",
//           ),
//         ),
//       );
//     }
//     setState(() {});
//   }
//
//   void _addClearRoute() {
//     _polylines.add(
//       Polyline(
//         polylineId: PolylineId("clear_route"),
//         color: Colors.green,
//         width: 5,
//         points: [
//           _initialPosition,
//           LatLng(23.8103, 90.4125),
//         ],
//       ),
//     );
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Google Maps Traffic Layer")),
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: _initialPosition,
//           zoom: 14,
//         ),
//         trafficEnabled: true,
//         markers: _markers,
//         polylines: _polylines,
//         onMapCreated: (GoogleMapController controller) {
//           _controller = controller;
//         },
//       ),
//     );
//   }
// }
