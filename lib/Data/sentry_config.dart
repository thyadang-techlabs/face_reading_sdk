/// Sentry 설정 관리 클래스
class SentryConfig {
  static const String _defaultDsn = '';

  /// 환경 변수에서 DSN을 가져오거나 기본값을 반환
  static String get dsn {
    const dsnFromEnv = String.fromEnvironment('SENTRY_DSN');
    return dsnFromEnv.isNotEmpty ? dsnFromEnv : _defaultDsn;
  }

  /// 디버그 모드 여부
  static bool get isDebugMode =>
      const bool.fromEnvironment('dart.vm.product') == false;

  /// 프로덕션 환경 여부
  static bool get isProduction => !isDebugMode;

  /// 트레이스 샘플링 비율 (프로덕션에서는 낮춤)
  static double get tracesSampleRate => isDebugMode ? 1.0 : 0.1;

  /// 스크린샷 첨부 여부 (디버그 모드에서만)
  static bool get attachScreenshot => isDebugMode;

  /// 뷰 계층 첨부 여부 (디버그 모드에서만)
  static bool get attachViewHierarchy => isDebugMode;
}
