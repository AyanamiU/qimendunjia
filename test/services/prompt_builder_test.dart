import 'package:flutter_test/flutter_test.dart';
import 'package:qimen/models/qimen_chart.dart';
import 'package:qimen/services/ai/prompt_builder.dart';

void main() {
  test('prompt contains question and all palaces', () {
    final chart = QimenChart.empty();
    final prompt = const PromptBuilder().buildUserPrompt(chart: chart, userInput: '事业如何？');

    expect(prompt, contains('事业如何？'));
    expect(prompt, contains('巽四宫'));
    expect(prompt, contains('乾六宫'));
  });
}
