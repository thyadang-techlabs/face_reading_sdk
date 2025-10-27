import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'face_reading_sdk_platform_interface.dart';

/// An implementation of [FaceReadingSdkPlatform] that uses method channels.
class MethodChannelFaceReadingSdk extends FaceReadingSdkPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('face_reading_sdk');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
