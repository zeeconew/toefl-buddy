/// File: lib/core/utils/app_logger.dart
/// Purpose: Centralized logging utility for debugging and monitoring
/// Dependencies: logger package

import 'package:logger/logger.dart';

/// Application-wide logger
/// Provides consistent logging with different levels and pretty formatting
class AppLogger {
  // Singleton instance
  static final AppLogger _instance = AppLogger._internal();

  factory AppLogger() => _instance;

  AppLogger._internal();

  // Logger instance with custom configuration
  late final Logger _logger;

  /// Initialize logger with custom settings
  void init({bool isDebugMode = true}) {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
      ),
      level: isDebugMode ? Level.debug : Level.warning,
    );
  }

  // ════════════════════════════════════════════
  // Log Methods
  // ════════════════════════════════════════════

  /// Debug log - for detailed debugging information
  static void debug(
    String message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    _instance._logger.d(
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Info log - for general information
  static void info(
    String message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    _instance._logger.i(
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Warning log - for warnings that don't stop execution
  static void warning(
    String message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    _instance._logger.w(
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Error log - for errors that need attention
  static void error(
    String message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    _instance._logger.e(
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// WTF log - for critical errors that should never happen
  static void wtf(
    String message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    _instance._logger.f(
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  // ════════════════════════════════════════════
  // Feature-specific Loggers
  // ════════════════════════════════════════════

  /// Log database operations
  static void database(String message) {
    debug('🗄️ [DATABASE] $message');
  }

  /// Log network requests
  static void network(String message) {
    debug('🌐 [NETWORK] $message');
  }

  /// Log navigation events
  static void navigation(String message) {
    debug('🧭 [NAVIGATION] $message');
  }

  /// Log state changes (Cubit/Bloc)
  static void state(String message) {
    debug('🔄 [STATE] $message');
  }

  /// Log API calls
  static void api(String message) {
    debug('📡 [API] $message');
  }

  /// Log authentication events
  static void auth(String message) {
    debug('🔐 [AUTH] $message');
  }

  /// Log SRS algorithm operations
  static void srs(String message) {
    debug('🧠 [SRS] $message');
  }

  /// Log AI operations
  static void ai(String message) {
    debug('🤖 [AI] $message');
  }

  // ════════════════════════════════════════════
  // Helper Methods
  // ════════════════════════════════════════════

  /// Log method entry (for debugging)
  static void methodEntry(String methodName) {
    debug('➡️ Entering: $methodName');
  }

  /// Log method exit (for debugging)
  static void methodExit(String methodName) {
    debug('⬅️ Exiting: $methodName');
  }

  /// Log performance timing
  static void performance(
    String operation,
    Duration duration,
  ) {
    debug(
      '⏱️ [PERFORMANCE] $operation took ${duration.inMilliseconds}ms',
    );
  }
}