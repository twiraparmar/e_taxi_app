import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class Log {
  // Singleton instance
  static final Log _instance = Log._internal();

  // Logger instance
  late final Logger _logger;
  static bool enabled = !kReleaseMode;

  // Private constructor
  Log._internal() {
    _logger = Logger(
        // printer: PrettyPrinter(
        //   methodCount: 0, // No stack trace
        //   errorMethodCount: 3, // Stack trace for errors
        //   lineLength: 80, // Maximum length of log lines
        //   colors: true, // Enable colorful logs
        //   printEmojis: true, // Enable emojis in logs
        //   printTime: false, // Disable timestamp in logs
        // ),
        );
  }

  // Factory method to return the singleton instance
  factory Log() {
    return _instance;
  }

  // Debug log
  void d(String message) {
    if (enabled) _logger.d(message);
  }

  // Error log
  void e(String message) {
    if (enabled) _logger.e(message);
  }

  // Info log
  void i(String message) {
    if (enabled) _logger.i(message);
  }

  // Warning log
  void w(String message) {
    if (enabled) _logger.w(message);
  }

  // Trace log
  void t(String message) {
    if (enabled) _logger.t(message);
  }
}
