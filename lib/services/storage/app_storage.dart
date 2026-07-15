import '../../models/ai_settings.dart';
import '../../models/qimen_chart.dart';

abstract class AppStorage {
  Future<AiSettings> loadAiSettings();
  Future<void> saveAiSettings(AiSettings settings);

  Future<QimenChart?> loadCurrentChart();
  Future<void> saveCurrentChart(QimenChart chart);
}
