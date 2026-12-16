import 'dart:convert';
import '../../core/constants/app_constants.dart';
import '../models/app_settings.dart';
import '../services/local_storage_service.dart';

class SettingsRepository {
  final JungleStorage _storage;

  SettingsRepository(this._storage);

  AppSettings loadSettings() {
    final raw = _storage.getString(AppConstants.keySettings);
    if (raw == null || raw.isEmpty) return const AppSettings();
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return AppSettings.fromJson(decoded);
    } catch (_) {
      return const AppSettings();
    }
  }

  Future<void> saveSettings(AppSettings settings) async {
    await _storage.setString(
      AppConstants.keySettings,
      jsonEncode(settings.toJson()),
    );
  }
}
