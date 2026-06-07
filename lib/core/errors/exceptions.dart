/// File: lib/core/errors/exceptions.dart
/// Purpose: Define exception types for error handling in data layer
/// Dependencies: None

/// Base exception class
/// Exceptions are thrown in data layer and converted to Failures in repositories
class AppException implements Exception {
  final String message;
  final int? code;
  
  const AppException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'AppException: $message (code: $code)';
}

// ════════════════════════════════════════════
// Database Exceptions
// ════════════════════════════════════════════

/// Exception when database operation fails
class DatabaseException extends AppException {
  const DatabaseException({
    String message = 'Database operation failed',
    int? code,
  }) : super(message: message, code: code);
}

/// Exception when data is not found
class NotFoundException extends AppException {
  const NotFoundException({
    String message = 'Data not found',
    int? code,
  }) : super(message: message, code: code);
}

/// Exception when inserting duplicate data
class DuplicateException extends AppException {
  const DuplicateException({
    String message = 'Duplicate entry',
    int? code,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// Network Exceptions
// ════════════════════════════════════════════

/// Exception when network request fails
class NetworkException extends AppException {
  const NetworkException({
    String message = 'Network error',
    int? code,
  }) : super(message: message, code: code);
}

/// Exception when server returns error
class ServerException extends AppException {
  const ServerException({
    String message = 'Server error',
    int? code,
  }) : super(message: message, code: code);
}

/// Exception when request times out
class TimeoutException extends AppException {
  const TimeoutException({
    String message = 'Request timeout',
    int? code,
  }) : super(message: message, code: code);
}

/// Exception when no internet connection
class ConnectionException extends AppException {
  const ConnectionException({
    String message = 'No internet connection',
    int? code,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// Validation Exceptions
// ════════════════════════════════════════════

/// Exception when validation fails
class ValidationException extends AppException {
  const ValidationException({
    String message = 'Validation failed',
    int? code,
  }) : super(message: message, code: code);
}

/// Exception when parsing fails
class ParsingException extends AppException {
  const ParsingException({
    String message = 'Failed to parse data',
    int? code,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// API Exceptions
// ════════════════════════════════════════════

/// Exception when API call fails
class APIException extends AppException {
  const APIException({
    String message = 'API error',
    int? code,
  }) : super(message: message, code: code);
}

/// Exception when unauthorized
class UnauthorizedException extends AppException {
  const UnauthorizedException({
    String message = 'Unauthorized',
    int? code = 401,
  }) : super(message: message, code: code);
}

/// Exception when forbidden
class ForbiddenException extends AppException {
  const ForbiddenException({
    String message = 'Forbidden',
    int? code = 403,
  }) : super(message: message, code: code);
}

// ════════════════════════════════════════════
// Cache Exceptions
// ════════════════════════════════════════════

/// Exception when cache operation fails
class CacheException extends AppException {
  const CacheException({
    String message = 'Cache error',
    int? code,
  }) : super(message: message, code: code);
}