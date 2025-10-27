// In order to *not* need this ignore, consider extracting the "web" version
// of your plugin as a separate package, instead of inlining it in the same
// package as the core of your plugin.
// ignore: avoid_web_libraries_in_flutter

import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:web/web.dart' as web;

import 'face_reading_sdk_platform_interface.dart';

/// A web implementation of the FaceReadingSdkPlatform of the FaceReadingSdk plugin.
class FaceReadingSdkWeb extends FaceReadingSdkPlatform {
  /// Constructs a FaceReadingSdkWeb
  FaceReadingSdkWeb();

  static void registerWith(Registrar registrar) {
    FaceReadingSdkPlatform.instance = FaceReadingSdkWeb();
  }

  /// Returns a [String] containing the version of the platform.
  @override
  Future<String?> getPlatformVersion() async {
    final version = web.window.navigator.userAgent;
    return version;
  }
}
