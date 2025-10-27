import 'dart:io';
import 'package:camera/camera.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum FaceReadingImageSource {
  camera,
  gallery,
}

enum FaceReadingImageStatus {
  initial,
  loading,
  selected,
  error,
}

enum CameraStatus {
  initial,
  initializing,
  ready,
  error,
}

class FaceReadingState extends Equatable {
  final File? selectedImage;
  final Uint8List? selectedImageBytes; // 웹용 이미지 데이터
  final FaceReadingImageStatus imageStatus;
  final String? errorMessage;
  final bool isAnalyzing;

  // 카메라 관련 상태
  final CameraStatus cameraStatus;
  final String? cameraErrorMessage;
  final bool isCameraCapturing;
  final bool hasMultipleCameras;

  const FaceReadingState({
    this.selectedImage,
    this.selectedImageBytes,
    this.imageStatus = FaceReadingImageStatus.initial,
    this.errorMessage,
    this.isAnalyzing = false,
    this.cameraStatus = CameraStatus.initial,
    this.cameraErrorMessage,
    this.isCameraCapturing = false,
    this.hasMultipleCameras = false,
  });

  @override
  List<Object?> get props => [
        selectedImage,
        selectedImageBytes,
        imageStatus,
        errorMessage,
        isAnalyzing,
        cameraStatus,
        cameraErrorMessage,
        isCameraCapturing,
        hasMultipleCameras,
      ];

  FaceReadingState copyWith({
    File? selectedImage,
    Uint8List? selectedImageBytes,
    FaceReadingImageStatus? imageStatus,
    String? errorMessage,
    bool? isAnalyzing,
    CameraStatus? cameraStatus,
    String? cameraErrorMessage,
    bool? isCameraCapturing,
    bool? hasMultipleCameras,
  }) {
    return FaceReadingState(
      selectedImage: selectedImage ?? this.selectedImage,
      selectedImageBytes: selectedImageBytes ?? this.selectedImageBytes,
      imageStatus: imageStatus ?? this.imageStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      isAnalyzing: isAnalyzing ?? this.isAnalyzing,
      cameraStatus: cameraStatus ?? this.cameraStatus,
      cameraErrorMessage: cameraErrorMessage ?? this.cameraErrorMessage,
      isCameraCapturing: isCameraCapturing ?? this.isCameraCapturing,
      hasMultipleCameras: hasMultipleCameras ?? this.hasMultipleCameras,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'selectedImage': selectedImage?.path,
      'selectedImageBytes': selectedImageBytes,
      'imageStatus': imageStatus.name,
      'errorMessage': errorMessage,
      'isAnalyzing': isAnalyzing,
      'cameraStatus': cameraStatus.name,
      'cameraErrorMessage': cameraErrorMessage,
      'isCameraCapturing': isCameraCapturing,
      'hasMultipleCameras': hasMultipleCameras,
    };
  }

  factory FaceReadingState.fromJson(Map<String, dynamic> json) {
    return FaceReadingState(
      selectedImage:
          json['selectedImage'] != null ? File(json['selectedImage']) : null,
      selectedImageBytes: json['selectedImageBytes'],
      imageStatus: FaceReadingImageStatus.values.firstWhere(
        (e) => e.name == json['imageStatus'],
        orElse: () => FaceReadingImageStatus.initial,
      ),
      errorMessage: json['errorMessage'],
      isAnalyzing: json['isAnalyzing'] ?? false,
      cameraStatus: CameraStatus.values.firstWhere(
        (e) => e.name == json['cameraStatus'],
        orElse: () => CameraStatus.initial,
      ),
      cameraErrorMessage: json['cameraErrorMessage'],
      isCameraCapturing: json['isCameraCapturing'] ?? false,
      hasMultipleCameras: json['hasMultipleCameras'] ?? false,
    );
  }
}
