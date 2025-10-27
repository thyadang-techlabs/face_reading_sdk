import 'dart:io';

import 'package:face_reading_sdk/Service/camera_service.dart';
import 'package:face_reading_sdk/Service/face_reading_error_handle_service.dart';
import 'package:face_reading_sdk/State/Bloc/face_reading_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class FaceReadingBloc extends Cubit<FaceReadingState> {
  final ImagePicker _imagePicker = ImagePicker();
  final CameraService _cameraService;
  final FaceReadingErrorHandleService _errorHandler =
      FaceReadingErrorHandleService();

  CameraService get cameraService => _cameraService;

  FaceReadingBloc({
    required CameraService cameraService,
  })  : _cameraService = cameraService,
        super(const FaceReadingState());

  @override
  Future<void> close() {
    _cameraService
        .dispose(); // ✅ BLoC close 시 (사진 찍는 화면에서 갑자기 앱 종료) 자동으로 Service도 dispose
    return super.close();
  }

  Future<void> selectImageFromCamera() async {
    try {
      emit(state.copyWith(
        imageStatus: FaceReadingImageStatus.loading,
        errorMessage: null,
      ));

      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image != null) {
        await handleSelectedImage(image);
      } else {
        emit(state.copyWith(
          imageStatus: FaceReadingImageStatus.initial,
          errorMessage: null,
        ));
      }
    } catch (e, stackTrace) {
      // 에러 트래킹 추가
      _errorHandler.trackError(
        feature: 'face_reading_camera',
        method: 'selectImageFromCamera',
        error: e,
        stackTrace: stackTrace,
        additionalData: {
          'error_class': 'FaceReadingBloc',
          'error_method': 'selectImageFromCamera',
          'error_message': e.toString(),
          'source': 'camera',
          'maxWidth': 1024,
          'maxHeight': 1024,
          'imageQuality': 85,
        },
      );

      emit(state.copyWith(
        imageStatus: FaceReadingImageStatus.error,
        errorMessage: '카메라에서 사진을 가져오는 중 오류가 발생했습니다: $e',
      ));
    }
  }

  Future<void> selectImageFromGallery() async {
    try {
      emit(state.copyWith(
        imageStatus: FaceReadingImageStatus.loading,
        errorMessage: null,
      ));

      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image != null) {
        await handleSelectedImage(image);
      } else {
        emit(state.copyWith(
          imageStatus: FaceReadingImageStatus.initial,
          errorMessage: null,
        ));
      }
    } catch (e, stackTrace) {
      // 에러 트래킹 추가
      _errorHandler.trackError(
        feature: 'face_reading_gallery',
        method: 'selectImageFromGallery',
        error: e,
        stackTrace: stackTrace,
        additionalData: {
          'error_class': 'FaceReadingBloc',
          'error_method': 'selectImageFromGallery',
          'error_message': e.toString(),
          'source': 'gallery',
          'maxWidth': 1024,
          'maxHeight': 1024,
          'imageQuality': 85,
        },
      );

      emit(state.copyWith(
        imageStatus: FaceReadingImageStatus.error,
        errorMessage: '갤러리에서 사진을 가져오는 중 오류가 발생했습니다: $e',
      ));
    }
  }

  Future<void> handleSelectedImage(XFile image) async {
    try {
      if (kIsWeb) {
        // 웹에서는 Uint8List로 이미지 데이터 저장
        final Uint8List imageBytes = await image.readAsBytes();
        emit(state.copyWith(
          selectedImage: null,
          selectedImageBytes: imageBytes,
          imageStatus: FaceReadingImageStatus.selected,
          errorMessage: null,
        ));
      } else {
        // 모바일에서는 File로 저장
        emit(state.copyWith(
          selectedImage: File(image.path),
          selectedImageBytes: null,
          imageStatus: FaceReadingImageStatus.selected,
          errorMessage: null,
        ));
      }
    } catch (e, stackTrace) {
      // 에러 트래킹 추가
      _errorHandler.trackError(
        feature: 'face_reading_image_processing',
        method: 'handleSelectedImage',
        error: e,
        stackTrace: stackTrace,
        additionalData: {
          'error_class': 'FaceReadingBloc',
          'error_method': 'handleSelectedImage',
          'error_message': e.toString(),
          'imagePath': image.path,
          'imageName': image.name,
          'isWeb': kIsWeb,
        },
      );

      emit(state.copyWith(
        imageStatus: FaceReadingImageStatus.error,
        errorMessage: '이미지 처리 중 오류가 발생했습니다: $e',
      ));
    }
  }

  void clearImage() {
    try {
      emit(state.copyWith(
        selectedImage: null,
        selectedImageBytes: null,
        imageStatus: FaceReadingImageStatus.initial,
        errorMessage: null,
        isAnalyzing: false,
      ));
    } catch (e, stackTrace) {
      // 에러 트래킹 추가
      _errorHandler.trackError(
        feature: 'face_reading_image_processing',
        method: 'clearImage',
        error: e,
        stackTrace: stackTrace,
        additionalData: {
          'error_class': 'FaceReadingBloc',
          'error_method': 'clearImage',
          'error_message': e.toString(),
        },
      );
    }
  }

  void startAnalysis() {
    if (state.selectedImage != null || state.selectedImageBytes != null) {
      emit(state.copyWith(isAnalyzing: true));
    }
  }

  void stopAnalysis() {
    emit(state.copyWith(isAnalyzing: false));
  }

  void reset() {
    emit(const FaceReadingState());
  }

  // 카메라 초기화
  Future<void> initializeCamera() async {
    try {
      emit(state.copyWith(
        cameraStatus: CameraStatus.initializing,
        cameraErrorMessage: null,
      ));

      await _cameraService.initializeCamera();

      emit(state.copyWith(
        hasMultipleCameras: _cameraService.hasMultipleCameras,
        cameraStatus: CameraStatus.ready,
        cameraErrorMessage: null,
      ));
    } catch (e, stackTrace) {
      // 에러 트래킹 추가
      _errorHandler.trackError(
        feature: 'face_reading_camera',
        method: 'initializeCamera',
        error: e,
        stackTrace: stackTrace,
        additionalData: {
          'error_class': 'FaceReadingBloc',
          'error_method': 'initializeCamera',
          'error_message': e.toString(),
          'hasMultipleCameras': _cameraService.hasMultipleCameras,
        },
      );

      emit(state.copyWith(
        cameraStatus: CameraStatus.error,
        cameraErrorMessage: '카메라 초기화 중 오류가 발생했습니다: $e',
      ));
    }
  }

  // 카메라 전환
  Future<void> switchCamera() async {
    try {
      await _cameraService.switchCamera();

      emit(state.copyWith(
        cameraStatus: CameraStatus.ready,
        cameraErrorMessage: null,
      ));
    } catch (e, stackTrace) {
      // 에러 트래킹 추가
      _errorHandler.trackError(
        feature: 'face_reading_camera',
        method: 'switchCamera',
        error: e,
        stackTrace: stackTrace,
        additionalData: {
          'error_class': 'FaceReadingBloc',
          'error_method': 'switchCamera',
          'error_message': e.toString(),
          'hasMultipleCameras': state.hasMultipleCameras,
          'currentCameraStatus': state.cameraStatus.name,
        },
      );

      emit(state.copyWith(
        cameraStatus: CameraStatus.error,
        cameraErrorMessage: '카메라 전환 중 오류가 발생했습니다: $e',
      ));
    }
  }

  // 사진 촬영
  Future<void> takePicture() async {
    try {
      emit(state.copyWith(isCameraCapturing: true));

      final image = await _cameraService.takePicture();

      if (image.path.isNotEmpty) {
        await handleSelectedImage(image);
      }

      emit(state.copyWith(isCameraCapturing: false));
    } catch (e, stackTrace) {
      // 에러 트래킹 추가
      _errorHandler.trackError(
        feature: 'face_reading_camera',
        method: 'takePicture',
        error: e,
        stackTrace: stackTrace,
        additionalData: {
          'error_class': 'FaceReadingBloc',
          'error_method': 'takePicture',
          'error_message': e.toString(),
          'cameraStatus': state.cameraStatus.name,
          'hasMultipleCameras': state.hasMultipleCameras,
        },
      );

      emit(state.copyWith(
        isCameraCapturing: false,
        errorMessage: '사진 촬영 중 오류가 발생했습니다: $e',
      ));
    }
  }

  // 카메라 리소스 해제
  Future<void> disposeCamera() async {
    try {
      await _cameraService.dispose();
      emit(state.copyWith(
        cameraStatus: CameraStatus.initial,
        cameraErrorMessage: null,
        isCameraCapturing: false,
      ));
    } catch (e, stackTrace) {
      // 에러 트래킹 추가
      _errorHandler.trackError(
        feature: 'face_reading_camera',
        method: 'disposeCamera',
        error: e,
        stackTrace: stackTrace,
        additionalData: {
          'error_class': 'FaceReadingBloc',
          'error_method': 'disposeCamera',
          'error_message': e.toString(),
          'currentCameraStatus': state.cameraStatus.name,
          'isCameraCapturing': state.isCameraCapturing,
        },
      );

      emit(state.copyWith(
        cameraStatus: CameraStatus.error,
        cameraErrorMessage: '카메라 리소스 해제 중 오류가 발생했습니다: $e',
      ));
    }
  }
}
