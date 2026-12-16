import 'dart:convert';
import '../../core/constants/app_constants.dart';
import '../models/learning_progress.dart';
import '../services/local_storage_service.dart';

class ProgressRepository {
  final JungleStorage _storage;

  ProgressRepository(this._storage);

  Map<String, LearningProgress> loadAllProgress() {
    final raw = _storage.getString(AppConstants.keyProgressMap);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map(
        (key, value) => MapEntry(
          key,
          LearningProgress.fromJson(value as Map<String, dynamic>),
        ),
      );
    } catch (_) {
      return {};
    }
  }

  LearningProgress getForProfile(String profileId) {
    final all = loadAllProgress();
    return all[profileId] ?? LearningProgress(profileId: profileId);
  }

  Future<void> saveForProfile(LearningProgress progress) async {
    final all = loadAllProgress();
    all[progress.profileId] = progress;
    final encoded = jsonEncode(
      all.map((k, v) => MapEntry(k, v.toJson())),
    );
    await _storage.setString(AppConstants.keyProgressMap, encoded);
  }
}
