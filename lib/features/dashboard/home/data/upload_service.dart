import 'dart:async';

class UploadService {
  Stream<double> upload() async* {
    for (int i = 1; i <= 100; i++) {
      await Future.delayed(
        const Duration(milliseconds: 30),
      );

      yield i / 100;
    }
  }
}