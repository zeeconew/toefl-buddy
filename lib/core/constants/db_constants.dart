/// File: lib/core/constants/db_constants.dart
/// Purpose: Database-related constants (Isar schemas, collection names)
/// Dependencies: None

/// Database constants for Isar collections and configurations
abstract class DbConstants {
  // ════════════════════════════════════════════
  // Database Info
  // ════════════════════════════════════════════
  
  /// Database name
  static const String dbName = 'toefl_buddy';
  
  /// Database directory name
  static const String dbDirectory = 'toefl_buddy_db';
  
  // ════════════════════════════════════════════
  // Collection Names (Isar Schemas)
  // ════════════════════════════════════════════
  
  /// Words collection
  static const String wordsCollection = 'words';
  
  /// Word progress collection (SRS data)
  static const String wordProgressCollection = 'word_progress';
  
  /// User profile collection
  static const String userProfileCollection = 'user_profile';
  
  /// Daily missions collection
  static const String dailyMissionsCollection = 'daily_missions';
  
  /// Writing sessions collection
  static const String writingSessionsCollection = 'writing_sessions';
  
  /// Mistakes collection
  static const String mistakesCollection = 'mistakes';
  
  // ════════════════════════════════════════════
  // Field Names (for queries)
  // ════════════════════════════════════════════
  
  static const String fieldId = 'id';
  static const String fieldWord = 'word';
  static const String fieldIsBookmarked = 'isBookmarked';
  static const String fieldIsCustom = 'isCustom';
  static const String fieldNextReviewDate = 'nextReviewDate';
  static const String fieldStatus = 'status';
  static const String fieldDate = 'date';
  
  // ════════════════════════════════════════════
  // Default Values
  // ════════════════════════════════════════════
  
  /// Default daily new words target
  static const int defaultNewWordsTarget = 10;
  
  /// Default daily review words target
  static const int defaultReviewTarget = 20;
  
  /// Initial ease factor for SM-2 algorithm
  static const double initialEaseFactor = 2.5;
  
  /// Minimum ease factor
  static const double minEaseFactor = 1.3;
}