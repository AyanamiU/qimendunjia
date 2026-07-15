import '../../models/ai_message.dart';
import '../../models/ai_settings.dart';
import '../../models/qimen_chart.dart';
import 'ai_client.dart';
import 'prompt_builder.dart';

class MockAiClient implements AiClient {
  const MockAiClient({this.promptBuilder = const PromptBuilder()});

  final PromptBuilder promptBuilder;

  @override
  Future<AiMessage> send({
    required AiSettings settings,
    required QimenChart chart,
    required List<AiMessage> history,
    required String userInput,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final question = userInput.trim().isEmpty ? chart.basicInfo.question : userInput.trim();
    final filledPalaces = chart.palaces.where((palace) {
      return [
        palace.heavenStem,
        palace.earthStem,
        palace.star,
        palace.door,
        palace.deity,
      ].any((value) => value.trim().isNotEmpty);
    }).length;

    return AiMessage.assistant('''这是模拟解盘结果，用于在未配置真实 API 时验证界面流程。

问题：${question.trim().isEmpty ? '未填写' : question}
已填写宫位：$filledPalaces / 9

简析：当前 MVP 采用手动排盘模式。请先补全关键宫位的八神、九星、八门、天盘、地盘信息，再在设置中配置 Anthropic 或 OpenAI-compatible API 获取真实解盘。

传统文化参考提示：解盘结果仅供交流与学习，不应作为医疗、法律、投资等决策依据。''');
  }
}
