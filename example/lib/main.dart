import 'package:flutter/material.dart';
import 'package:face_reading_sdk/face_reading_sdk.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Face Reading SDK Example',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: Scaffold(
        body: SafeArea(
          child: FaceReadingMain(),
        ),
      ),
    );
  }
}
