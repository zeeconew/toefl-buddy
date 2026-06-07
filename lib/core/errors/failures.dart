/// File: lib/core/errors/failures.dart
/// Purpose: Define failure types for error handling across the app
/// Dependencies: equatable

import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
/// Using Equatable for value comparison
abstract class Failure extends Equatable {
  final String message;
  final int? code;
  
  const Failure({
    required this.message,
    this.code,
  });
  
  @override
  List<Object?> get props => [message, code];
}

// ════════════════════════════════════════════
// Database Failures (Isar)
// ════════════════════════════════════════════

/// Failure when database operation fails
class DatabaseFailure extends Failure {
  const DatabaseFailure({
    String message = 'Database operation failed',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when data is not found in database
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    String message = 'Data not found',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when inserting duplicate data
class DuplicateFailure extends Failure {
  const DuplicateFailure({
    String message = 'Duplicate entry',
    int? code,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// Network Failures
// ════════════════════════════════════════════

/// Failure when network request fails
class NetworkFailure extends Failure {
  const NetworkFailure({
    String message = 'Network error occurred',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when server returns error
class ServerFailure extends Failure {
  const ServerFailure({
    String message = 'Server error occurred',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when request times out
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    String message = 'Request timeout',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when no internet connection
class ConnectionFailure extends Failure {
  const ConnectionFailure({
    String message = 'No internet connection',
    int? code,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// Authentication Failures
// ════════════════════════════════════════════

/// Failure when user is not authenticated
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    String message = 'Unauthorized access',
    int? code = 401,
  }) : super(message: message, code: code);
}

/// Failure when user doesn't have permission
class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    String message = 'Access forbidden',
    int? code = 403,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// Validation Failures
// ════════════════════════════════════════════

/// Failure when input validation fails
class ValidationFailure extends Failure {
  const ValidationFailure({
    String message = 'Invalid input',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when data format is invalid
class FormatFailure extends Failure {
  const FormatFailure({
    String message = 'Invalid format',
    int? code,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// AI/API Specific Failures
// ════════════════════════════════════════════

/// Failure when AI API call fails
class AIFailure extends Failure {
  const AIFailure({
    String message = 'AI service error',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when API key is invalid
class APIKeyFailure extends Failure {
  const APIKeyFailure({
    String message = 'Invalid API key',
    int? code = 401,
  }) : super(message: message, code: code);
}

/// Failure when API quota is exceeded
class QuotaExceededFailure extends Failure {
  const QuotaExceededFailure({
    String message = 'API quota exceeded',
    int? code = 429,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// General Failures
// ════════════════════════════════════════════

/// Failure for unknown/unexpected errors
class UnknownFailure extends Failure {
  const UnknownFailure({
    String message = 'An unexpected error occurred',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when cache operation fails
class CacheFailure extends Failure {
  const CacheFailure({
    String message = 'Cache error',
    int? code,
  }) : super(message: message, code: code);
}

/// Failure when parsing data fails
class ParsingFailure extends Failure {
  const ParsingFailure({
    String message = 'Failed to parse data',
    int? code,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// Helper Extension
// ════════════════════════════════════════════

/// Extension to convert Failure to user-friendly message
extension FailureX on Failure {
  /// Get user-friendly error message
  String get userMessage {
    switch (runtimeType) {
      case ConnectionFailure:
        return 'Please check your internet connection';
      case NetworkFailure:
        return 'Network error. Please try again';
      case ServerFailure:
        return 'Server is not responding. Please try later';
      case TimeoutFailure:
        return 'Request timed out. Please try again';
      case NotFoundFailure:
        return 'Data not found';
      case ValidationFailure:
        return message;
      case AIFailure:
        return 'AI service is temporarily unavailable';
      case QuotaExceededFailure:
        return 'Daily limit reached. Please try tomorrow';
      default:
        return 'Something went wrong. Please try again';
    }
  }
}