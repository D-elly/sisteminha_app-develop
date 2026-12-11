import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class AppLogger {
  static final _instance = AppLogger._internal();

  factory AppLogger() => _instance;

  late final Logger logger;

  AppLogger._internal() {
    if (kReleaseMode) {
      logger = Logger(
        level: Level.info,
        printer: PrettyPrinter(
          methodCount: 0,
          colors: true,
          dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        ),
      );
    } else {
      logger = Logger(
        level: Level.trace,
        printer: PrettyPrinter(
          methodCount: 2,
          errorMethodCount: 5,
          colors: true,
          printEmojis: true,
          dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        ),
      );
    }
  }

  void t(dynamic message, {dynamic error, StackTrace? stackTrace}) =>
      logger.t("💬 TRACE: $message", error: error, stackTrace: stackTrace);

  void d(dynamic message, {dynamic error, StackTrace? stackTrace}) =>
      logger.d("🔧 DEBUG: $message", error: error, stackTrace: stackTrace);

  void i(dynamic message, {dynamic error, StackTrace? stackTrace}) =>
      logger.i("💡 INFO: $message", error: error, stackTrace: stackTrace);

  void w(dynamic message, {dynamic error, StackTrace? stackTrace}) =>
      logger.w("⚠️ WARNING: $message", error: error, stackTrace: stackTrace);

  void e(dynamic message, {dynamic error, StackTrace? stackTrace}) =>
      logger.e("❌ ERROR: $message", error: error, stackTrace: stackTrace);

  void f(dynamic message, {dynamic error, StackTrace? stackTrace}) =>
      logger.f("🔥 FATAL: $message", error: error, stackTrace: stackTrace);
}
