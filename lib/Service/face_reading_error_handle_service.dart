import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';
import 'package:face_reading_sdk/Data/sentry_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class FaceReadingErrorHandleService {
  static final FaceReadingErrorHandleService _instance =
      FaceReadingErrorHandleService._internal();
  factory FaceReadingErrorHandleService() => _instance;
  FaceReadingErrorHandleService._internal();

  void initialize() {
    FlutterError.onError = (details) =>
        _handleError('flutter_error', details.exception, details.stack, {
          'library': details.library,
          'context': details.context?.toString(),
        });

    PlatformDispatcher.instance.onError = (error, stack) {
      _handleError('platform_error', error, stack);
      return true;
    };
  }

  Future runWithErrorHandling(VoidCallback appRunner) async {
    try {
      await SentryFlutter.init(
        (options) {
          options.dsn = SentryConfig.dsn;
          options.tracesSampleRate = SentryConfig.tracesSampleRate;
          options.debug = SentryConfig.isDebugMode;
          options.enableAutoSessionTracking = true;
          options.attachScreenshot = SentryConfig.attachScreenshot;
          options.attachViewHierarchy = SentryConfig.attachViewHierarchy;
        },
        appRunner: () => runZonedGuarded(appRunner,
            (error, stack) => _handleError('zone_error', error, stack)),
      );
    } catch (e) {
      developer.log('Sentry 초기화 실패, fallback 모드로 실행: $e');
      runZonedGuarded(appRunner,
          (error, stack) => _handleError('zone_error_fallback', error, stack));
    }
  }

  void trackError({
    required String feature,
    required String method,
    required dynamic error,
    StackTrace? stackTrace,
    Map<String, dynamic>? additionalData,
  }) {
    if (!kIsWeb) {
      //웹일 때만 에러 추적.
      //앱일 땐 Sentry가 연결 안 돼있기 때문.
      return;
    }

    _handleError(feature, error, stackTrace, additionalData);
  }

  void _handleError(String feature, dynamic error, StackTrace? stackTrace,
      [Map<String, dynamic>? additionalData]) {
    // 로깅
    developer.log('ERROR in $feature: $error',
        name: 'FaceReadingError', error: error, stackTrace: stackTrace);

    if (kDebugMode) {
      print('🔴 FaceReading Error: $error');
    }

    // Sentry 전송
    try {
      Sentry.captureException(
        error,
        stackTrace: stackTrace,
        withScope: (scope) {
          scope.setTag('feature', feature);
          scope.setTag('platform', defaultTargetPlatform.name);
          scope.setTag('isDebug', kDebugMode.toString());
          if (additionalData != null) {
            scope.setExtra('additional_data', additionalData);
          }
        },
      );
    } catch (e) {
      developer.log('Sentry 에러 전송 실패: $e');
    }
  }
}
