import '../../models/ai_message.dart';
import '../../models/ai_settings.dart';
import '../../models/qimen_chart.dart';

abstract class AiClient {
  Future<AiMessage> send({
    required AiSettings settings,
    required QimenChart chart,
    required List<AiMessage> history,
    required String userInput,
  });
}

class AiClientException implements Exception {
  const AiClientException(this.message);

  final String message;

  @override
  String toString() => message;
}
