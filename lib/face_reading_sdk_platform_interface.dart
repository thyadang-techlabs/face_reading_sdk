import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'face_reading_sdk_method_channel.dart';

abstract class FaceReadingSdkPlatform extends PlatformInterface {
  /// Constructs a FaceReadingSdkPlatform.
  FaceReadingSdkPlatform() : super(token: _token);

  static final Object _token = Object();

  static FaceReadingSdkPlatform _instance = MethodChannelFaceReadingSdk();

  /// The default instance of [FaceReadingSdkPlatform] to use.
  ///
  /// Defaults to [MethodChannelFaceReadingSdk].
  static FaceReadingSdkPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FaceReadingSdkPlatform] when
  /// they register themselves.
  static set instance(FaceReadingSdkPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
