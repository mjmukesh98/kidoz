import 'dart:convert';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../models/child_profile.dart';
import '../services/local_storage_service.dart';

class ProfileRepository {
  final JungleStorage _storage;

  ProfileRepository(this._storage);

  ChildProfile _defaultProfile() => ChildProfile(
        id: AppConstants.defaultProfileId,
        name: AppStrings.defaultExplorerName,
        avatarId: AppConstants.avatarIds.first,
        ageGroup: AppStrings.ageGroups[1],
        createdAt: DateTime.now(),
      );

  ChildProfile loadProfile() {
    final raw = _storage.getString(AppConstants.keyProfile);
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        return ChildProfile.fromJson(decoded)
            .copyWith(id: AppConstants.defaultProfileId);
      } catch (_) {}
    }

    // Migrate first entry if legacy multi-profile list exists
    final legacyRaw = _storage.getString(AppConstants.keyLegacyProfiles);
    if (legacyRaw != null && legacyRaw.isNotEmpty) {
      try {
        final list = jsonDecode(legacyRaw) as List<dynamic>;
        if (list.isNotEmpty) {
          final first =
              ChildProfile.fromJson(list.first as Map<String, dynamic>)
                  .copyWith(id: AppConstants.defaultProfileId);
          return first;
        }
      } catch (_) {}
    }

    return _defaultProfile();
  }

  Future<void> saveProfile(ChildProfile profile) async {
    final normalized = profile.copyWith(id: AppConstants.defaultProfileId);
    await _storage.setString(
      AppConstants.keyProfile,
      jsonEncode(normalized.toJson()),
    );
  }

  bool isOnboardingDone() =>
      _storage.getBool(AppConstants.keyOnboardingDone, defaultValue: false);

  Future<void> setOnboardingDone(bool done) async {
    await _storage.setBool(AppConstants.keyOnboardingDone, done);
  }
}
