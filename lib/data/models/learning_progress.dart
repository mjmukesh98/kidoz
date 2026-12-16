class LearningProgress {
  final String profileId;
  final int stars;
  final int diamonds;
  final int streakDays;
  final int dailyLessonsCompleted;
  final int dailyGoalTarget;
  final int totalMinutesLearned;
  final int totalLessonsCompleted;
  final String lastActivityDate; // yyyy-MM-dd
  final String lastVisitedRoute;
  final String lastVisitedTitle;
  final List<String> completedLetters;
  final List<int> completedNumbers;
  final List<String> completedHindiSymbols;
  final List<String> unlockedZoneIds;
  final Map<String, int> zoneLevelStars; // e.g. "alphabet_forest_1": 3
  final Map<String, double> categoryProgress; // categoryId -> 0.0..1.0
  final Map<String, int> gameHighScores; // gameId -> score
  final List<String> unlockedBadges;
  final List<String> unlockedCharacters;
  final List<int> weeklyMinutes; // 7 days Mon..Sun
  final int chestsOpened;
  final bool dailyRewardClaimed;

  const LearningProgress({
    required this.profileId,
    this.stars = 0,
    this.diamonds = 0,
    this.streakDays = 0,
    this.dailyLessonsCompleted = 0,
    this.dailyGoalTarget = 5,
    this.totalMinutesLearned = 0,
    this.totalLessonsCompleted = 0,
    this.lastActivityDate = '',
    this.lastVisitedRoute = '/alphabet',
    this.lastVisitedTitle = 'ABC Alphabet Forest',
    this.completedLetters = const [],
    this.completedNumbers = const [],
    this.completedHindiSymbols = const [],
    this.unlockedZoneIds = const [
      'alphabet_forest',
      'number_mountain',
      'color_waterfall',
      'animal_kingdom',
    ],
    this.zoneLevelStars = const {},
    this.categoryProgress = const {},
    this.gameHighScores = const {},
    this.unlockedBadges = const [],
    this.unlockedCharacters = const ['lion'],
    this.weeklyMinutes = const [0, 0, 0, 0, 0, 0, 0],
    this.chestsOpened = 0,
    this.dailyRewardClaimed = false,
  });

  int get explorerLevel => 1 + (stars ~/ 25);

  double get levelProgress => (stars % 25) / 25.0;

  double get dailyGoalProgress =>
      (dailyLessonsCompleted / dailyGoalTarget).clamp(0.0, 1.0);

  double overallCategoryProgress(int totalCategories) {
    if (totalCategories <= 0 || categoryProgress.isEmpty) return 0.0;
    final sum = categoryProgress.values
        .fold<double>(0.0, (acc, v) => acc + v.clamp(0.0, 1.0));
    return (sum / totalCategories).clamp(0.0, 1.0);
  }

  int get startedCategoriesCount =>
      categoryProgress.values.where((v) => v > 0.0).length;

  double get averageQuizScore {
    if (gameHighScores.isEmpty) return 0.0;
    final values = gameHighScores.values;
    final sum = values.fold<int>(0, (a, b) => a + b);
    return (sum / values.length).clamp(0, 100).toDouble();
  }

  LearningProgress copyWith({
    String? profileId,
    int? stars,
    int? diamonds,
    int? streakDays,
    int? dailyLessonsCompleted,
    int? dailyGoalTarget,
    int? totalMinutesLearned,
    int? totalLessonsCompleted,
    String? lastActivityDate,
    String? lastVisitedRoute,
    String? lastVisitedTitle,
    List<String>? completedLetters,
    List<int>? completedNumbers,
    List<String>? completedHindiSymbols,
    List<String>? unlockedZoneIds,
    Map<String, int>? zoneLevelStars,
    Map<String, double>? categoryProgress,
    Map<String, int>? gameHighScores,
    List<String>? unlockedBadges,
    List<String>? unlockedCharacters,
    List<int>? weeklyMinutes,
    int? chestsOpened,
    bool? dailyRewardClaimed,
  }) {
    return LearningProgress(
      profileId: profileId ?? this.profileId,
      stars: stars ?? this.stars,
      diamonds: diamonds ?? this.diamonds,
      streakDays: streakDays ?? this.streakDays,
      dailyLessonsCompleted:
          dailyLessonsCompleted ?? this.dailyLessonsCompleted,
      dailyGoalTarget: dailyGoalTarget ?? this.dailyGoalTarget,
      totalMinutesLearned: totalMinutesLearned ?? this.totalMinutesLearned,
      totalLessonsCompleted:
          totalLessonsCompleted ?? this.totalLessonsCompleted,
      lastActivityDate: lastActivityDate ?? this.lastActivityDate,
      lastVisitedRoute: lastVisitedRoute ?? this.lastVisitedRoute,
      lastVisitedTitle: lastVisitedTitle ?? this.lastVisitedTitle,
      completedLetters: completedLetters ?? this.completedLetters,
      completedNumbers: completedNumbers ?? this.completedNumbers,
      completedHindiSymbols:
          completedHindiSymbols ?? this.completedHindiSymbols,
      unlockedZoneIds: unlockedZoneIds ?? this.unlockedZoneIds,
      zoneLevelStars: zoneLevelStars ?? this.zoneLevelStars,
      categoryProgress: categoryProgress ?? this.categoryProgress,
      gameHighScores: gameHighScores ?? this.gameHighScores,
      unlockedBadges: unlockedBadges ?? this.unlockedBadges,
      unlockedCharacters: unlockedCharacters ?? this.unlockedCharacters,
      weeklyMinutes: weeklyMinutes ?? this.weeklyMinutes,
      chestsOpened: chestsOpened ?? this.chestsOpened,
      dailyRewardClaimed: dailyRewardClaimed ?? this.dailyRewardClaimed,
    );
  }

  Map<String, dynamic> toJson() => {
        'profileId': profileId,
        'stars': stars,
        'diamonds': diamonds,
        'streakDays': streakDays,
        'dailyLessonsCompleted': dailyLessonsCompleted,
        'dailyGoalTarget': dailyGoalTarget,
        'totalMinutesLearned': totalMinutesLearned,
        'totalLessonsCompleted': totalLessonsCompleted,
        'lastActivityDate': lastActivityDate,
        'lastVisitedRoute': lastVisitedRoute,
        'lastVisitedTitle': lastVisitedTitle,
        'completedLetters': completedLetters,
        'completedNumbers': completedNumbers,
        'completedHindiSymbols': completedHindiSymbols,
        'unlockedZoneIds': unlockedZoneIds,
        'zoneLevelStars': zoneLevelStars,
        'categoryProgress': categoryProgress,
        'gameHighScores': gameHighScores,
        'unlockedBadges': unlockedBadges,
        'unlockedCharacters': unlockedCharacters,
        'weeklyMinutes': weeklyMinutes,
        'chestsOpened': chestsOpened,
        'dailyRewardClaimed': dailyRewardClaimed,
      };

  factory LearningProgress.fromJson(Map<String, dynamic> json) {
    return LearningProgress(
      profileId: json['profileId'] as String,
      stars: json['stars'] as int? ?? 0,
      diamonds: json['diamonds'] as int? ?? 0,
      streakDays: json['streakDays'] as int? ?? 0,
      dailyLessonsCompleted: json['dailyLessonsCompleted'] as int? ?? 0,
      dailyGoalTarget: json['dailyGoalTarget'] as int? ?? 5,
      totalMinutesLearned: json['totalMinutesLearned'] as int? ?? 0,
      totalLessonsCompleted: json['totalLessonsCompleted'] as int? ?? 0,
      lastActivityDate: json['lastActivityDate'] as String? ?? '',
      lastVisitedRoute: json['lastVisitedRoute'] as String? ?? '/alphabet',
      lastVisitedTitle:
          json['lastVisitedTitle'] as String? ?? 'ABC Alphabet Forest',
      completedLetters:
          List<String>.from(json['completedLetters'] as List? ?? const []),
      completedNumbers:
          List<int>.from(json['completedNumbers'] as List? ?? const []),
      completedHindiSymbols: List<String>.from(
          json['completedHindiSymbols'] as List? ?? const <String>[]),
      unlockedZoneIds: List<String>.from(
        json['unlockedZoneIds'] as List? ??
            const [
              'alphabet_forest',
              'number_mountain',
              'color_waterfall',
              'animal_kingdom',
            ],
      ),
      zoneLevelStars: Map<String, int>.from(
        (json['zoneLevelStars'] as Map? ?? const <String, int>{})
            .map((k, v) => MapEntry(k.toString(), (v as num).toInt())),
      ),
      categoryProgress: Map<String, double>.from(
        (json['categoryProgress'] as Map? ?? const <String, double>{})
            .map((k, v) => MapEntry(k.toString(), (v as num).toDouble())),
      ),
      gameHighScores: Map<String, int>.from(
        (json['gameHighScores'] as Map? ?? const <String, int>{})
            .map((k, v) => MapEntry(k.toString(), (v as num).toInt())),
      ),
      unlockedBadges: List<String>.from(
        json['unlockedBadges'] as List? ?? const <String>[],
      ),
      unlockedCharacters: List<String>.from(
        json['unlockedCharacters'] as List? ?? const ['lion'],
      ),
      weeklyMinutes: List<int>.from(
        json['weeklyMinutes'] as List? ?? const [0, 0, 0, 0, 0, 0, 0],
      ),
      chestsOpened: json['chestsOpened'] as int? ?? 0,
      dailyRewardClaimed: json['dailyRewardClaimed'] as bool? ?? false,
    );
  }
}
