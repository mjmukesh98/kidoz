import 'package:shared_preferences/shared_preferences.dart';

/// Storage contract used by repositories via Provider.
/// Currently backed by offline-first [LocalStorageService] (`SharedPreferences`)
/// so kids can play without internet or Firebase setup.
abstract class JungleStorage {
  Future<void> init();
  String? getString(String key);
  Future<void> setString(String key, String value);
  bool getBool(String key, {bool defaultValue = false});
  Future<void> setBool(String key, bool value);
  Future<void> remove(String key);
}

class LocalStorageService implements JungleStorage {
  SharedPreferences? _prefs;
  final Map<String, Object> _memoryFallback = {};

  @override
  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (_) {
      _prefs = null;
    }
  }

  @override
  String? getString(String key) {
    if (_prefs != null) return _prefs!.getString(key);
    final v = _memoryFallback[key];
    return v is String ? v : null;
  }

  @override
  Future<void> setString(String key, String value) async {
    _memoryFallback[key] = value;
    await _prefs?.setString(key, value);
  }

  @override
  bool getBool(String key, {bool defaultValue = false}) {
    if (_prefs != null) return _prefs!.getBool(key) ?? defaultValue;
    final v = _memoryFallback[key];
    return v is bool ? v : defaultValue;
  }

  @override
  Future<void> setBool(String key, bool value) async {
    _memoryFallback[key] = value;
    await _prefs?.setBool(key, value);
  }

  @override
  Future<void> remove(String key) async {
    _memoryFallback.remove(key);
    await _prefs?.remove(key);
  }
}
