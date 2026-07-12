import 'package:dev_task/core/services/remote/dio_helper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('DioHelper initializes with the GitHub API base URL', () {
    DioHelper.init();

    expect(DioHelper.dio.options.baseUrl, 'https://api.github.com');
  });
}
