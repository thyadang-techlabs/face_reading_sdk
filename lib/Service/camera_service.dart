import 'package:camera/camera.dart';

class CameraService {
  CameraController? _controller;
  List<CameraDescription>? _availableCameras;

  // 카메라 초기화
  Future<void> initializeCamera({
    bool useFrontCamera = true,
  }) async {
    _availableCameras ??= await availableCameras();

    if (_controller != null && _controller!.value.isInitialized) {
      //이미 초기화 된 상태이므로 바로 return;
      return;
    }

    if (_availableCameras!.isEmpty) {
      throw Exception('사용 가능한 카메라가 없습니다.');
    }

    final camera = useFrontCamera
        ? _availableCameras!.firstWhere(
            (camera) => camera.lensDirection == CameraLensDirection.front)
        : _availableCameras!.firstWhere(
            (camera) => camera.lensDirection == CameraLensDirection.back);

    _controller = CameraController(camera, ResolutionPreset.high);
    await _controller!.initialize();

    return;
  }

  // 카메라 전환
  Future<void> switchCamera() async {
    if (_controller == null || _availableCameras!.length <= 1) {
      throw Exception('카메라가 초기화되지 않았습니다.');
    }

    final isCurrentCameraBack =
        _controller!.description.lensDirection == CameraLensDirection.back;

    await _controller!.dispose();
    return await initializeCamera(useFrontCamera: isCurrentCameraBack);
  }

  // 사진 촬영
  Future<XFile> takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      throw Exception('카메라가 초기화되지 않았습니다.');
    }

    return await _controller!.takePicture();
  }

  // 카메라 정보
  CameraController get cameraController {
    if (_controller == null) {
      if (_availableCameras?.isNotEmpty ?? false) {
        final camera = _availableCameras!.first;
        _controller = CameraController(camera, ResolutionPreset.high);
      } else {
        throw Exception('사용 가능한 카메라가 없습니다.');
      }
    }
    return _controller!;
  }

  bool get hasMultipleCameras => (_availableCameras?.length ?? 0) > 1;

  // 리소스 해제
  Future<void> dispose() async {
    await _controller?.dispose();
    _controller = null;
    _availableCameras = null;
  }
}
