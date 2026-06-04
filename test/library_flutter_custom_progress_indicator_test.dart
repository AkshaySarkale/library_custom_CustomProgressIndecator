import 'package:flutter_test/flutter_test.dart';
import 'package:library_flutter_custom_progress_indicator/library_flutter_custom_progress_indicator.dart';

void main() {
  test('CustomProgressIndicator can be created', () {
    final indicator = CustomProgressIndicator.circular(value: 0.5);
    expect(indicator, isNotNull);
  });
}
