import 'package:flutter/foundation.dart';
import '../../../core/constants/learning_content_data.dart';
import '../../../data/models/learning_progress.dart';
import '../../../data/repositories/progress_repository.dart';

class ProgressViewModel extends ChangeNotifier {
  final ProgressRepository _repo;
  String _profileId;
  LearningProgress _progress;

  ProgressViewModel(this._repo, this._profileId)
      : _progress = _repo.getForProfile(_profileId);

  LearningProgress get progress => _progress;

  void syncProfile(String profileId) {
    if (_profileId == profileId) return;
    _profileId = profileId;
    _progress = _repo.getForProfile(profileId);
    notifyListeners();
  }

  Future<void> _save(LearningProgress next) async {
    _progress = _evaluateUnlocks(next);
    notifyListeners();
    await _repo.saveForProfile(_progress);
  }

  LearningProgress _evaluateUnlocks(LearningProgress p) {
    final badges = Set<String>.from(p.unlockedBadges);
    for (final b in LearningContentData.rewardBadges) {
      if (p.stars >= b.requiredStars) badges.add(b.id);
    }
    final chars = Set<String>.from(p.unlockedCharacters);
    for (final c in LearningContentData.companions) {
      if (p.stars >= c.unlockStars) chars.add(c.id);
    }
    final zones = Set<String>.from(p.unlockedZoneIds);
    for (final z in LearningContentData.adventureZones) {
      if (p.stars >= z.requiredStarsToUnlock) zones.add(z.id);
    }
    return p.copyWith(
      unlockedBadges: badges.toList(),
      unlockedCharacters: chars.toList(),
      unlockedZoneIds: zones.toList(),
    );
  }

  Future<void> recordLastVisited(String route, String title) async {
    await _save(
      _progress.copyWith(lastVisitedRoute: route, lastVisitedTitle: title),
    );
  }

  Future<void> completeLesson({
    required String categoryId,
    String? secondaryCategoryId,
    int earnedStars = 3,
    int earnedDiamonds = 1,
    int minutesSpent = 2,
    double progressBump = 0.08,
    String? completedLetter,
    int? completedNumber,
    String? completedHindiSymbol,
    String? zoneId,
    int? zoneLevel,
  }) async {
    final letters = List<String>.from(_progress.completedLetters);
    if (completedLetter != null && !letters.contains(completedLetter)) {
      letters.add(completedLetter);
    }
    final numbers = List<int>.from(_progress.completedNumbers);
    if (completedNumber != null && !numbers.contains(completedNumber)) {
      numbers.add(completedNumber);
    }
    final hindiSymbols = List<String>.from(_progress.completedHindiSymbols);
    if (completedHindiSymbol != null &&
        !hindiSymbols.contains(completedHindiSymbol)) {
      hindiSymbols.add(completedHindiSymbol);
    }

    final catMap = Map<String, double>.from(_progress.categoryProgress);
    final nextPrimary =
        ((catMap[categoryId] ?? 0.0) + progressBump).clamp(0.0, 1.0);
    catMap[categoryId] = nextPrimary;

    if (categoryId == 'alphabet') {
      final byLetters =
          (letters.length / LearningContentData.alphabetItems.length)
              .clamp(0.0, 1.0);
      if (byLetters > nextPrimary) catMap['alphabet'] = byLetters;
    } else if (categoryId == 'numbers') {
      final byNumbers = (numbers.length / 100.0).clamp(0.0, 1.0);
      if (byNumbers > nextPrimary) catMap['numbers'] = byNumbers;
    } else if (categoryId == 'hindi') {
      final byHindi =
          (hindiSymbols.length / LearningContentData.hindiItems.length)
              .clamp(0.0, 1.0);
      if (byHindi > nextPrimary) catMap['hindi'] = byHindi;
    }

    if (secondaryCategoryId != null && secondaryCategoryId.isNotEmpty) {
      catMap[secondaryCategoryId] =
          ((catMap[secondaryCategoryId] ?? 0.0) + progressBump).clamp(0.0, 1.0);
    }

    final zoneStars = Map<String, int>.from(_progress.zoneLevelStars);
    if (zoneId != null && zoneLevel != null) {
      final key = '${zoneId}_$zoneLevel';
      final prev = zoneStars[key] ?? 0;
      if (earnedStars > prev) zoneStars[key] = earnedStars.clamp(1, 3);
    }

    final weekly = List<int>.from(_progress.weeklyMinutes);
    final todayIdx = (DateTime.now().weekday - 1).clamp(0, 6);
    if (weekly.length == 7) {
      weekly[todayIdx] = weekly[todayIdx] + minutesSpent;
    }

    final todayStr = DateTime.now().toIso8601String().split('T').first;
    final isFirstActivity = _progress.lastActivityDate.isEmpty;
    final isNewDay =
        !isFirstActivity && _progress.lastActivityDate != todayStr;
    final nextStreak = isFirstActivity
        ? 1
        : (isNewDay ? _progress.streakDays + 1 : _progress.streakDays);
    final nextDaily = (isFirstActivity || isNewDay)
        ? 1
        : _progress.dailyLessonsCompleted + 1;

    await _save(
      _progress.copyWith(
        stars: _progress.stars + earnedStars,
        diamonds: _progress.diamonds + earnedDiamonds,
        dailyLessonsCompleted: nextDaily,
        streakDays: nextStreak,
        dailyRewardClaimed: isNewDay ? false : _progress.dailyRewardClaimed,
        lastActivityDate: todayStr,
        totalLessonsCompleted: _progress.totalLessonsCompleted + 1,
        totalMinutesLearned: _progress.totalMinutesLearned + minutesSpent,
        completedLetters: letters,
        completedNumbers: numbers,
        completedHindiSymbols: hindiSymbols,
        categoryProgress: catMap,
        zoneLevelStars: zoneStars,
        weeklyMinutes: weekly,
      ),
    );
  }

  Future<void> recordGameScore({
    required String gameId,
    required String categoryId,
    required int score,
    required int starsEarned,
  }) async {
    final scores = Map<String, int>.from(_progress.gameHighScores);
    final prev = scores[gameId] ?? 0;
    if (score > prev) scores[gameId] = score;

    final catMap = Map<String, double>.from(_progress.categoryProgress);
    catMap[categoryId] = ((catMap[categoryId] ?? 0.0) + 0.12).clamp(0.0, 1.0);

    final weekly = List<int>.from(_progress.weeklyMinutes);
    final todayIdx = (DateTime.now().weekday - 1).clamp(0, 6);
    if (weekly.length == 7) weekly[todayIdx] = weekly[todayIdx] + 3;

    final todayStr = DateTime.now().toIso8601String().split('T').first;
    final isFirstActivity = _progress.lastActivityDate.isEmpty;
    final isNewDay =
        !isFirstActivity && _progress.lastActivityDate != todayStr;
    final nextStreak = isFirstActivity
        ? 1
        : (isNewDay ? _progress.streakDays + 1 : _progress.streakDays);
    final nextDaily = (isFirstActivity || isNewDay)
        ? 1
        : _progress.dailyLessonsCompleted + 1;

    await _save(
      _progress.copyWith(
        stars: _progress.stars + starsEarned,
        diamonds: _progress.diamonds + (starsEarned >= 3 ? 2 : 1),
        totalLessonsCompleted: _progress.totalLessonsCompleted + 1,
        dailyLessonsCompleted: nextDaily,
        streakDays: nextStreak,
        dailyRewardClaimed: isNewDay ? false : _progress.dailyRewardClaimed,
        lastActivityDate: todayStr,
        totalMinutesLearned: _progress.totalMinutesLearned + 3,
        gameHighScores: scores,
        categoryProgress: catMap,
        weeklyMinutes: weekly,
      ),
    );
  }

  Future<void> openTreasureChest() async {
    await _save(
      _progress.copyWith(
        stars: _progress.stars + 8,
        diamonds: _progress.diamonds + 5,
        chestsOpened: _progress.chestsOpened + 1,
      ),
    );
  }

  Future<void> claimDailyReward() async {
    if (_progress.dailyRewardClaimed) return;
    await _save(
      _progress.copyWith(
        stars: _progress.stars + 10,
        diamonds: _progress.diamonds + 3,
        dailyRewardClaimed: true,
      ),
    );
  }

  Future<void> resetProgress() async {
    _progress = LearningProgress(profileId: _profileId);
    notifyListeners();
    await _repo.saveForProfile(_progress);
  }
}
