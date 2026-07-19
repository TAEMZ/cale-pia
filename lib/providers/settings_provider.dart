import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider with ChangeNotifier {
  bool _useGeezNumerals = true;
  TimeOfDay _notificationTime = const TimeOfDay(hour: 8, minute: 0);
  SharedPreferences? _prefs;

  SettingsProvider() {
    _loadSettings();
  }

  bool get useGeezNumerals => _useGeezNumerals;
  TimeOfDay get notificationTime => _notificationTime;

  Future<void> _loadSettings() async {
    _prefs = await SharedPreferences.getInstance();
    _useGeezNumerals = _prefs?.getBool('useGeezNumerals') ?? true;
    
    int hour = _prefs?.getInt('notificationHour') ?? 8;
    int minute = _prefs?.getInt('notificationMinute') ?? 0;
    _notificationTime = TimeOfDay(hour: hour, minute: minute);
    
    notifyListeners();
  }

  Future<void> toggleNumeralSystem() async {
    _useGeezNumerals = !_useGeezNumerals;
    await _prefs?.setBool('useGeezNumerals', _useGeezNumerals);
    notifyListeners();
  }

  Future<void> setNotificationTime(TimeOfDay time) async {
    _notificationTime = time;
    await _prefs?.setInt('notificationHour', time.hour);
    await _prefs?.setInt('notificationMinute', time.minute);
    notifyListeners();
  }
}
