/// File: lib/core/utils/date_helper.dart
/// Purpose: Date and time utility functions
/// Dependencies: intl package

import 'package:intl/intl.dart';

/// Helper class for date and time operations
/// Used for formatting dates, calculating streaks, and handling time zones
class DateHelper {
  // ════════════════════════════════════════════
  // Date Formatting
  // ════════════════════════════════════════════
  
  /// Format date as "Jan 15, 2024"
  static String formatDate(DateTime date) {
    return DateFormat('MMM d, y').format(date);
  }
  
  /// Format date as "15/01/2024"
  static String formatDateShort(DateTime date) {
    return DateFormat('dd/MM/y').format(date);
  }
  
  /// Format date as "January 15, 2024"
  static String formatDateLong(DateTime date) {
    return DateFormat('MMMM d, y').format(date);
  }
  
  /// Format time as "14:30"
  static String formatTime(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }
  
  /// Format date and time as "Jan 15, 2024 14:30"
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('MMM d, y HH:mm').format(dateTime);
  }
  
  /// Format relative time: "2 days ago", "in 3 days"
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now);
    
    if (difference.inDays > 0) {
      return 'in ${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'}';
    } else if (difference.inDays < 0) {
      final days = difference.inDays.abs();
      return '$days ${days == 1 ? 'day' : 'days'} ago';
    } else if (difference.inHours > 0) {
      return 'in ${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'}';
    } else if (difference.inHours < 0) {
      final hours = difference.inHours.abs();
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return 'in ${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'}';
    } else if (difference.inMinutes < 0) {
      final minutes = difference.inMinutes.abs();
      return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'just now';
    }
  }
  
  // ════════════════════════════════════════════
  // Date Comparisons
  // ════════════════════════════════════════════
  
  /// Check if two dates are on the same day
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
  
  /// Check if date is today
  static bool isToday(DateTime date) {
    return isSameDay(date, DateTime.now());
  }
  
  /// Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return isSameDay(date, yesterday);
  }
  
  /// Check if date is tomorrow
  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return isSameDay(date, tomorrow);
  }
  
  /// Check if date is in the past
  static bool isPast(DateTime date) {
    return date.isBefore(DateTime.now());
  }
  
  /// Check if date is in the future
  static bool isFuture(DateTime date) {
    return date.isAfter(DateTime.now());
  }
  
  // ════════════════════════════════════════════
  // Date Calculations
  // ════════════════════════════════════════════
  
  /// Get start of day (00:00:00)
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  /// Get end of day (23:59:59)
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }
  
  /// Get number of days between two dates
  static int daysBetween(DateTime from, DateTime to) {
    from = startOfDay(from);
    to = startOfDay(to);
    return to.difference(from).inDays;
  }
  
  /// Add days to a date
  static DateTime addDays(DateTime date, int days) {
    return date.add(Duration(days: days));
  }
  
  /// Subtract days from a date
  static DateTime subtractDays(DateTime date, int days) {
    return date.subtract(Duration(days: days));
  }
  
  // ════════════════════════════════════════════
  // Streak Calculations (للـ Home Feature)
  // ════════════════════════════════════════════
  
  /// Calculate streak between last study date and today
  /// Returns:
  /// - Current streak if studied yesterday or today
  /// - 0 if streak is broken
  static int calculateStreak({
    required DateTime? lastStudyDate,
    required int currentStreak,
  }) {
    if (lastStudyDate == null) return 0;
    
    final today = startOfDay(DateTime.now());
    final lastStudy = startOfDay(lastStudyDate);
    final daysDiff = daysBetween(lastStudy, today);
    
    if (daysDiff == 0) {
      // Studied today - keep current streak
      return currentStreak;
    } else if (daysDiff == 1) {
      // Studied yesterday - increment streak
      return currentStreak + 1;
    } else {
      // Streak broken
      return 0;
    }
  }
  
  /// Check if user should study today to maintain streak
  static bool shouldStudyToday(DateTime? lastStudyDate) {
    if (lastStudyDate == null) return true;
    return !isToday(lastStudyDate);
  }
  
  // ════════════════════════════════════════════
  // Next Review Date (للـ SRS Feature)
  // ════════════════════════════════════════════
  
  /// Calculate next review date based on interval (in days)
  static DateTime calculateNextReviewDate(int intervalDays) {
    final now = DateTime.now();
    return startOfDay(now.add(Duration(days: intervalDays)));
  }
  
  /// Check if word is due for review today
  static bool isDueForReview(DateTime nextReviewDate) {
    final today = startOfDay(DateTime.now());
    final reviewDay = startOfDay(nextReviewDate);
    return reviewDay.isBefore(today) || reviewDay.isAtSameMomentAs(today);
  }
  
  /// Get number of overdue days
  static int getOverdueDays(DateTime nextReviewDate) {
    final today = startOfDay(DateTime.now());
    final reviewDay = startOfDay(nextReviewDate);
    
    if (reviewDay.isAfter(today)) return 0;
    return daysBetween(reviewDay, today);
  }
  
  // ════════════════════════════════════════════
  // Time Zone & UTC
  // ════════════════════════════════════════════
  
  /// Convert to UTC
  static DateTime toUtc(DateTime dateTime) {
    return dateTime.toUtc();
  }
  
  /// Convert from UTC to local
  static DateTime toLocal(DateTime dateTime) {
    return dateTime.toLocal();
  }
  
  /// Get current UTC time
  static DateTime nowUtc() {
    return DateTime.now().toUtc();
  }
  
  // ════════════════════════════════════════════
  // Parsing
  // ════════════════════════════════════════════
  
  /// Parse ISO 8601 string to DateTime
  static DateTime? parseIso8601(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }
  
  /// Convert DateTime to ISO 8601 string
  static String toIso8601(DateTime dateTime) {
    return dateTime.toIso8601String();
  }
}