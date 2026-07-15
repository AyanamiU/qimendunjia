import 'package:flutter/foundation.dart';

import '../../models/ai_message.dart';
import '../../models/ai_settings.dart';
import '../../models/palace.dart';
import '../../models/qimen_basic_info.dart';
import '../../models/qimen_chart.dart';
import '../../services/ai/ai_client.dart';
import '../../services/ai/ai_client_factory.dart';
import '../../services/storage/app_storage.dart';
import '../../services/storage/shared_preferences_storage.dart';

class HomeController extends ChangeNotifier {
  HomeController({
    AppStorage storage = const SharedPreferencesStorage(),
    AiClientFactory aiClientFactory = const AiClientFactory(),
  })  : _storage = storage,
        _aiClientFactory = aiClientFactory;

  final AppStorage _storage;
  final AiClientFactory _aiClientFactory;

  QimenChart _chart = QimenChart.empty();
  AiSettings _settings = AiSettings.defaults();
  final List<AiMessage> _messages = [];
  bool _isLoading = false;
  bool _isInitialized = false;

  QimenChart get chart => _chart;
  AiSettings get settings => _settings;
  List<AiMessage> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;

  Future<void> loadInitialState() async {
    if (_isInitialized) {
      return;
    }

    _settings = await _storage.loadAiSettings();
    _chart = await _storage.loadCurrentChart() ?? QimenChart.empty();
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> updateBasicInfo(QimenBasicInfo basicInfo) async {
    _chart = _chart.copyWith(basicInfo: basicInfo);
    notifyListeners();
    await _storage.saveCurrentChart(_chart);
  }

  Future<void> updatePalace(Palace palace) async {
    _chart = _chart.updatePalace(palace);
    notifyListeners();
    await _storage.saveCurrentChart(_chart);
  }

  Future<void> updateChartNotes(String notes) async {
    _chart = _chart.copyWith(chartNotes: notes);
    notifyListeners();
    await _storage.saveCurrentChart(_chart);
  }

  Future<void> saveSettings(AiSettings settings) async {
    _settings = settings;
    notifyListeners();
    await _storage.saveAiSettings(settings);
  }

  Future<void> clearChart() async {
    _chart = QimenChart.empty();
    _messages.clear();
    notifyListeners();
    await _storage.saveCurrentChart(_chart);
  }

  Future<void> sendInterpretation(String userInput) async {
    if (_isLoading) {
      return;
    }

    final input = userInput.trim().isEmpty ? '请根据当前盘面进行解盘。' : userInput.trim();
    _messages.add(AiMessage.user(input));
    _isLoading = true;
    notifyListeners();

    try {
      final client = _aiClientFactory.create(_settings.provider);
      final response = await client.send(
        settings: _settings,
        chart: _chart,
        history: _messages,
        userInput: input,
      );
      _messages.add(response);
    } on AiClientException catch (error) {
      _messages.add(AiMessage.assistant(error.message, isError: true));
    } catch (error) {
      _messages.add(AiMessage.assistant('请求失败：$error', isError: true));
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
