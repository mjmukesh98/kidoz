import 'package:flutter/foundation.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/child_profile.dart';
import '../../../data/repositories/profile_repository.dart';

class ProfilesViewModel extends ChangeNotifier {
  final ProfileRepository _repo;

  late ChildProfile _profile;
  late bool _onboardingDone;

  late String _draftName;
  late String _draftAvatarId;
  late String _draftAgeGroup;

  ProfilesViewModel(this._repo) {
    _profile = _repo.loadProfile();
    _onboardingDone = _repo.isOnboardingDone();
    syncDraftFromProfile();
  }

  ChildProfile get profile => _profile;
  bool get onboardingDone => _onboardingDone;

  String get draftName => _draftName;
  String get draftAvatarId => _draftAvatarId;
  String get draftAgeGroup => _draftAgeGroup;
  String get draftPreviewName =>
      _draftName.trim().isEmpty ? AppStrings.fallbackExplorerName : _draftName.trim();

  void syncDraftFromProfile() {
    _draftName = _profile.name;
    _draftAvatarId = AppConstants.avatarIds.contains(_profile.avatarId)
        ? _profile.avatarId
        : AppConstants.avatarIds.first;
    _draftAgeGroup = AppConstants.ageGroups.contains(_profile.ageGroup)
        ? _profile.ageGroup
        : AppConstants.ageGroups[1];
  }

  void setDraftName(String name) {
    _draftName = name;
    notifyListeners();
  }

  void setDraftAvatar(String avatarId) {
    _draftAvatarId = avatarId;
    notifyListeners();
  }

  void setDraftAgeGroup(String ageGroup) {
    _draftAgeGroup = ageGroup;
    notifyListeners();
  }

  Future<void> saveDraft() => updateProfile(
        name: _draftName,
        avatarId: _draftAvatarId,
        ageGroup: _draftAgeGroup,
      );

  Future<void> completeOnboarding() async {
    _onboardingDone = true;
    notifyListeners();
    await _repo.setOnboardingDone(true);
  }

  Future<void> updateProfile({
    required String name,
    required String avatarId,
    required String ageGroup,
  }) async {
    final trimmed = name.trim();
    _profile = _profile.copyWith(
      name: trimmed.isEmpty ? AppStrings.fallbackExplorerName : trimmed,
      avatarId: avatarId,
      ageGroup: ageGroup,
    );
    syncDraftFromProfile();
    notifyListeners();
    await _repo.saveProfile(_profile);
  }
}
