/// File: lib/core/constants/app_strings.dart
/// Purpose: Centralized string constants for the application
/// Dependencies: None

/// Application-wide string constants
/// Organized by feature/screen for easy maintenance and future i18n support
abstract class AppStrings {
  // ════════════════════════════════════════════
  // App General
  // ════════════════════════════════════════════
  
  static const String appName = 'TOEFL Buddy';
  static const String appTagline = 'Master TOEFL Vocabulary with AI';
  
  // ════════════════════════════════════════════
  // Common Actions
  // ════════════════════════════════════════════
  
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String search = 'Search';
  static const String filter = 'Filter';
  static const String close = 'Close';
  static const String confirm = 'Confirm';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String ok = 'OK';
  static const String retry = 'Retry';
  static const String loading = 'Loading...';
  
  // ════════════════════════════════════════════
  // Home Screen
  // ════════════════════════════════════════════
  
  static const String homeWelcome = 'Ready for today\'s mission?';
  static const String homeStreakTitle = 'Current Streak';
  static const String homeStreakDays = 'days';
  static const String homeDailyProgress = 'Daily Progress';
  static const String homeQuickNav = 'Quick Navigation';
  
  // Daily Missions
  static const String missionLearnNew = 'Learn New Words';
  static const String missionReview = 'Review Words';
  static const String missionCompleted = 'Mission Completed!';
  static const String missionInProgress = 'In Progress';
  
  // ════════════════════════════════════════════
  // Vocabulary Screen
  // ════════════════════════════════════════════
  
  static const String vocabularyTitle = 'Vocabulary';
  static const String vocabularySearchHint = 'Search for a word...';
  static const String vocabularyAllWords = 'All Words';
  static const String vocabularyMyWords = 'My Words';
  static const String vocabularyBookmarked = 'Bookmarked';
  static const String vocabularyNoResults = 'No words found';
  static const String vocabularyAddWord = 'Add New Word';
  
  // ════════════════════════════════════════════
  // Word Detail Screen
  // ════════════════════════════════════════════
  
  static const String wordDefinitions = 'Definitions';
  static const String wordSynonyms = 'Synonyms';
  static const String wordAntonyms = 'Antonyms';
  static const String wordCollocations = 'Collocations';
  static const String wordFamily = 'Word Family';
  static const String wordRoot = 'Root Word';
  static const String wordExamples = 'Examples';
  static const String wordTranslation = 'Translation';
  static const String wordShowTranslation = 'Show Translation';
  static const String wordHideTranslation = 'Hide Translation';
  static const String wordPronunciation = 'Pronunciation';
  
  // Parts of Speech
  static const String posNoun = 'noun';
  static const String posVerb = 'verb';
  static const String posAdjective = 'adjective';
  static const String posAdverb = 'adverb';
  static const String posPreposition = 'preposition';
  static const String posConjunction = 'conjunction';
  
  // ════════════════════════════════════════════
  // Review/SRS Screen
  // ════════════════════════════════════════════
  
  static const String reviewTitle = 'Review Session';
  static const String reviewProgress = 'Progress';
  static const String reviewComplete = 'Review Complete!';
  static const String reviewNoWords = 'No words to review today';
  static const String reviewFlipCard = 'Tap to flip';
  static const String reviewShowAnswer = 'Show Answer';
  
  // Quality Ratings
  static const String reviewAgain = 'Again';
  static const String reviewHard = 'Hard';
  static const String reviewGood = 'Good';
  static const String reviewEasy = 'Easy';
  
  // Quality Descriptions
  static const String reviewAgainDesc = 'I forgot';
  static const String reviewHardDesc = 'Difficult to recall';
  static const String reviewGoodDesc = 'Correct with effort';
  static const String reviewEasyDesc = 'Easy to recall';
  
  // ════════════════════════════════════════════
  // Writing Screen
  // ════════════════════════════════════════════
  
  static const String writingTitle = 'Writing Practice';
  static const String writingHint = 'Write your essay here...';
  static const String writingCheckAI = 'Check with AI';
  static const String writingChecking = 'Analyzing...';
  static const String writingResultTitle = 'AI Feedback';
  static const String writingCorrectedText = 'Corrected Text';
  static const String writingGrammarFeedback = 'Grammar Feedback';
  static const String writingVocabSuggestions = 'Vocabulary Suggestions';
  static const String writingNoText = 'Please write something first';
  
  // ════════════════════════════════════════════
  // Mistakes Screen
  // ════════════════════════════════════════════
  
  static const String mistakesTitle = 'Mistake Notebook';
  static const String mistakesTotalMistakes = 'Total Mistakes';
  static const String mistakesNoMistakes = 'No mistakes recorded yet';
  static const String mistakesReview = 'Review';
  static const String mistakesRepeated = 'times';
  
  // ════════════════════════════════════════════
  // Error Messages
  // ════════════════════════════════════════════
  
  static const String errorGeneral = 'Something went wrong';
  static const String errorNetwork = 'No internet connection';
  static const String errorServer = 'Server error. Please try again';
  static const String errorNotFound = 'Not found';
  static const String errorUnauthorized = 'Unauthorized access';
  static const String errorTimeout = 'Request timeout';
  static const String errorDatabase = 'Database error';
  
  // ════════════════════════════════════════════
  // Success Messages
  // ════════════════════════════════════════════
  
  static const String successWordAdded = 'Word added successfully';
  static const String successWordUpdated = 'Word updated successfully';
  static const String successWordDeleted = 'Word deleted successfully';
  static const String successBookmarked = 'Added to bookmarks';
  static const String successUnbookmarked = 'Removed from bookmarks';
  
  // ════════════════════════════════════════════
  // Settings
  // ════════════════════════════════════════════
  
  static const String settingsTitle = 'Settings';
  static const String settingsTheme = 'Theme';
  static const String settingsLight = 'Light';
  static const String settingsDark = 'Dark';
  static const String settingsSystem = 'System';
  static const String settingsNotifications = 'Notifications';
  static const String settingsDailyReminder = 'Daily Reminder';
  static const String settingsAbout = 'About';
  static const String settingsVersion = 'Version';
  
  // ════════════════════════════════════════════
  // Navigation
  // ════════════════════════════════════════════
  
  static const String navHome = 'Home';
  static const String navVocabulary = 'Vocabulary';
  static const String navWriting = 'Writing';
  static const String navMistakes = 'Mistakes';
  static const String navProfile = 'Profile';
  
  // ════════════════════════════════════════════
  // Onboarding (Future)
  // ════════════════════════════════════════════
  
  static const String onboardingWelcome = 'Welcome to TOEFL Buddy!';
  static const String onboardingTitle1 = 'Smart Learning';
  static const String onboardingDesc1 = 'Learn vocabulary using spaced repetition';
  static const String onboardingTitle2 = 'AI Assistance';
  static const String onboardingDesc2 = 'Get instant feedback on your writing';
  static const String onboardingTitle3 = 'Track Progress';
  static const String onboardingDesc3 = 'Monitor your learning journey';
  static const String onboardingGetStarted = 'Get Started';
  static const String onboardingSkip = 'Skip';
}