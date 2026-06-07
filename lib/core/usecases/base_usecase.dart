/// File: lib/core/usecases/base_usecase.dart
/// Purpose: Base class for all use cases following Clean Architecture
/// Dependencies: dartz (Either type)

import 'package:dartz/dartz.dart';
import 'package:toefl_buddy/core/errors/failures.dart';

/// Base interface for all use cases
/// 
/// Type: Return type of the use case
/// Params: Parameters required for the use case
/// 
/// Returns Either<Failure, Type>:
/// - Left: Failure (error case)
/// - Right: Type (success case)
/// 
/// Example:
/// ```dart
/// class GetWordUseCase implements UseCase<WordEntity, GetWordParams> {
///   @override
///   Future<Either<Failure, WordEntity>> call(GetWordParams params) async {
///     // Implementation
///   }
/// }
/// ```
abstract class UseCase<Type, Params> {
  /// Execute the use case
  Future<Either<Failure, Type>> call(Params params);
}

/// Use case with no parameters
/// 
/// Example:
/// ```dart
/// class GetAllWordsUseCase implements NoParamsUseCase<List<WordEntity>> {
///   @override
///   Future<Either<Failure, List<WordEntity>>> call() async {
///     // Implementation
///   }
/// }
/// ```
abstract class NoParamsUseCase<Type> {
  /// Execute the use case without parameters
  Future<Either<Failure, Type>> call();
}

/// Use case that returns Stream (for real-time data)
/// 
/// Example:
/// ```dart
/// class WatchWordsUseCase implements StreamUseCase<List<WordEntity>, NoParams> {
///   @override
///   Stream<Either<Failure, List<WordEntity>>> call(NoParams params) {
///     // Implementation
///   }
/// }
/// ```
abstract class StreamUseCase<Type, Params> {
  /// Execute the use case and return stream
  Stream<Either<Failure, Type>> call(Params params);
}

/// Use case that executes synchronously (no async)
/// 
/// Example:
/// ```dart
/// class CalculateStreakUseCase implements SyncUseCase<int, StreakParams> {
///   @override
///   Either<Failure, int> call(StreakParams params) {
///     // Implementation
///   }
/// }
/// ```
abstract class SyncUseCase<Type, Params> {
  /// Execute the use case synchronously
  Either<Failure, Type> call(Params params);
}

// ════════════════════════════════════════════
// Common Params Classes
// ════════════════════════════════════════════

/// Empty params for use cases that don't need parameters
class NoParams {
  const NoParams();
}

/// Params with single ID
class IdParams {
  final String id;
  
  const IdParams({required this.id});
}

/// Params with pagination
class PaginationParams {
  final int page;
  final int limit;
  
  const PaginationParams({
    required this.page,
    required this.limit,
  });
}

/// Params with search query
class SearchParams {
  final String query;
  
  const SearchParams({required this.query});
}