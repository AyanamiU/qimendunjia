import 'package:flutter_test/flutter_test.dart';
import 'package:qimen/models/ai_settings.dart';
import 'package:qimen/models/qimen_chart.dart';
import 'package:qimen/services/ai/mock_ai_client.dart';

void main() {
  test('mock client returns assistant message', () async {
    final message = await const MockAiClient().send(
      settings: AiSettings.defaults(),
      chart: QimenChart.empty(),
      history: const [],
      userInput: '测试',
    );

    expect(message.content, contains('模拟解盘结果'));
    expect(message.isError, isFalse);
  });
}
