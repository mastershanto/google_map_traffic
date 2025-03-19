import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_map_traffic/exam_collections_for_job/stream_practice_screen.dart';
import 'package:google_map_traffic/screens/location_screen.dart';
import 'package:google_map_traffic/screens/map_screen.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(23.966508204880004, 90.37997485184347),
    tilt: 20,
    bearing: -20,
    zoom: 16,
  );

  static const CameraPosition _kLake = CameraPosition(
    bearing: 192.8334901395799,
    target: LatLng(23.966508204880004, 90.37997485184347),
    tilt: 59.440717697143555,
    zoom: 19.151926040649414,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: InkWell(
          onTap: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MapScreen()),
            );
          },
          child: Text(" Click to Real Time Map"),
        ),
        actions: [
          InkWell(
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LocationScreen()),
              );
            },
            child: Text(" location"),
          ),
          InkWell(
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StreamPracticeScreen()),
              );
            },
            child: Text(" Go to Stream"),
          ),
        ],
      ),
      body: SafeArea(
        child: GoogleMap(
          mapType: MapType.hybrid,
          initialCameraPosition: _kGooglePlex,
          onMapCreated: (GoogleMapController controller) {
            _controller.complete(controller);
          },
          onTap: (LatLng position) {
            // log(position.latitude);
            print(position);
          },
          onLongPress: (LatLng position) {
            print("Long Pressed Position: $position");
          },
          onCameraMove: (cameraPosition) {
            print("Present Camera Position: $cameraPosition");
          },
          zoomControlsEnabled: true,
          zoomGesturesEnabled: true,
          compassEnabled: true,
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          markers: {
            Marker(
              markerId: MarkerId("initialPosition"),
              position: LatLng(23.966508204880004, 90.37997485184347),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueYellow,
              ),
              infoWindow: InfoWindow(title: "Maleker Bari", snippet: "This is snipped"),
              draggable: true,
              onDragEnd: (LatLng position){
                print("This is DragEnd: $position");
              },
              onDragStart: (LatLng position){
              print("This is onDragStart: $position");
                },
              onDrag: (LatLng position){
                print("This is Drag: $position");
              },

              onTap: (){
                print("On tapped on map");
              },
            ),
          },
          polylines: {
            Polyline(
              polylineId: const PolylineId("1st line"),
              color: Colors.red,
              width: 6,
              visible: true,
              endCap: Cap.buttCap,
              jointType: JointType.mitered,
              patterns: [
                PatternItem.gap(10),
                PatternItem.dash(10),
                PatternItem.dot,
                PatternItem.dash(10),
              ],
              points: [
                const LatLng(23.966082331866343, 90.37943335097673),
                const LatLng(23.966990785210086, 90.37952591141456),
                const LatLng(23.966821224404427, 90.38055140013155),
                const LatLng(23.96608717229526, 90.38093720072541),
                const LatLng(23.966082331866343, 90.37943335097673),
              ],
            ),
          },
          polygons: {
            Polygon(
              polygonId: PolygonId("1st Polygon"),
              fillColor: Colors.transparent,
              strokeColor: Colors.blue,
              strokeWidth: 4,

              consumeTapEvents: true,
              //for getting response by tapping.
              onTap: () {
                print("You have tapped on my area");
              },
              points: [
                const LatLng(23.967, 90.3795),
                const LatLng(23.9675, 90.3796),
                const LatLng(23.966, 90.381),
                const LatLng(23.9660, 90.381),
                const LatLng(23.9661, 90.3795),
              ],
            ),
          },
        circles: {
          Circle(circleId: CircleId("1st Circle"),
            center: LatLng(23.967, 90.3795),
            radius: 40,
            fillColor: Colors.pink.shade700,
            strokeColor: Colors.green,
            strokeWidth: 4,
            consumeTapEvents: true,
            onTap: () {
              print("This is my Circle Area");
            },


          ),
          Circle(circleId: CircleId("1st Circle"),
            center: LatLng(23.966000444135144, 90.38132322369674),
            radius: 75,
            fillColor: Colors.blue,
            strokeColor: Colors.green,
            strokeWidth: 4,
            consumeTapEvents: true,
            onTap: (){
              print("This is my Circle Area");
            },
          ),
          Circle(circleId: CircleId("1st Circle"),
            center: LatLng(23.965711793700855, 90.37956791657112),
            radius: 50,
            fillColor: Colors.yellow,
            strokeColor: Colors.green,
            strokeWidth: 4,
            consumeTapEvents: true,
            onTap: (){
              print("This is my Circle Area");
            },

          ),



        }),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _goToTheLake,
        label: const Text('To the lake!'),
        icon: const Icon(Icons.directions_boat),
      // ),
    ));
  }

  Future<void> _goToTheLake() async {
    final GoogleMapController controller = await _controller.future;
    await controller.animateCamera(CameraUpdate.newCameraPosition(_kLake));
  }
}
