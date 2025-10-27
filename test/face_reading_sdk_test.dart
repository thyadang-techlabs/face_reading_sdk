import 'package:flutter_test/flutter_test.dart';
import 'package:face_reading_sdk/face_reading_sdk.dart';

void main() {
  test('FaceReadingMain widget exports correctly', () {
    expect(FaceReadingMain, isA<Type>());
  });

  test('ThemeCheckService singleton exists', () {
    final service1 = ThemeCheckService();
    final service2 = ThemeCheckService();
    expect(service1, equals(service2));
  });
}
