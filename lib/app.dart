import 'package:flutter/material.dart';
import 'package:google_map_traffic/exam_collections_for_job/stream_practice_screen.dart';

import 'screens/home_screen.dart';

class GoogleMapsApp extends StatelessWidget {
  const GoogleMapsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
      // home: StreamPracticeScreen(),
    );
  }
}