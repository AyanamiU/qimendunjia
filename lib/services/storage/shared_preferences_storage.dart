import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../models/ai_settings.dart';
import '../../models/qimen_chart.dart';
import 'app_storage.dart';

class SharedPreferencesStorage implements AppStorage {
  const SharedPreferencesStorage();

  @override
  Future<AiSettings> loadAiSettings() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(AppConstants.aiSettingsKey);
    if (raw == null || raw.isEmpty) {
      return AiSettings.defaults();
    }

    try {
      return AiSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return AiSettings.defaults();
    }
  }

  @override
  Future<void> saveAiSettings(AiSettings settings) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(AppConstants.aiSettingsKey, jsonEncode(settings.toJson()));
  }

  @override
  Future<QimenChart?> loadCurrentChart() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(AppConstants.currentChartKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    try {
      return QimenChart.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveCurrentChart(QimenChart chart) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(AppConstants.currentChartKey, jsonEncode(chart.toJson()));
  }
}
