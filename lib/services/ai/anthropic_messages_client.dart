import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../models/ai_message.dart';
import '../../models/ai_settings.dart';
import '../../models/qimen_chart.dart';
import 'ai_client.dart';
import 'prompt_builder.dart';

class AnthropicMessagesClient implements AiClient {
  AnthropicMessagesClient({
    http.Client? httpClient,
    this.promptBuilder = const PromptBuilder(),
  }) : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;
  final PromptBuilder promptBuilder;

  @override
  Future<AiMessage> send({
    required AiSettings settings,
    required QimenChart chart,
    required List<AiMessage> history,
    required String userInput,
  }) async {
    if (settings.apiKey.trim().isEmpty) {
      throw const AiClientException('请先在设置中填写 Anthropic API Key。');
    }

    final endpoint = Uri.tryParse(settings.baseUrl.trim().isEmpty
        ? 'https://api.anthropic.com/v1/messages'
        : settings.baseUrl.trim());
    if (endpoint == null) {
      throw const AiClientException('Anthropic API 地址格式不正确。');
    }

    final response = await _httpClient.post(
      endpoint,
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': settings.apiKey.trim(),
        'anthropic-version': '2023-06-01',
      },
      body: jsonEncode({
        'model': settings.model.trim(),
        'max_tokens': settings.maxTokens,
        'system': settings.systemPrompt,
        'messages': [
          {
            'role': 'user',
            'content': promptBuilder.buildUserPrompt(chart: chart, userInput: userInput),
          },
        ],
      }),
    );

    final body = _decodeJson(response.body);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AiClientException(_readAnthropicError(response.statusCode, body));
    }

    final stopReason = body['stop_reason'] as String?;
    if (stopReason == 'refusal') {
      return AiMessage.assistant('模型拒绝了本次请求。请检查问题内容或降低敏感性后重试。', isError: true);
    }

    final content = body['content'];
    if (content is! List) {
      throw const AiClientException('Anthropic 响应格式异常：缺少 content。');
    }

    final text = content
        .whereType<Map>()
        .where((block) => block['type'] == 'text')
        .map((block) => block['text'] as String? ?? '')
        .where((value) => value.isNotEmpty)
        .join('\n');

    if (text.trim().isEmpty) {
      throw const AiClientException('Anthropic 未返回文本内容。');
    }

    return AiMessage.assistant(text);
  }

  Map<String, dynamic> _decodeJson(String text) {
    final decoded = jsonDecode(text);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    return const {};
  }

  String _readAnthropicError(int statusCode, Map<String, dynamic> body) {
    final error = body['error'];
    final message = error is Map ? error['message'] as String? : null;
    return switch (statusCode) {
      400 => '请求参数错误：${message ?? '请检查模型名、max_tokens 或请求内容。'}',
      401 => 'Anthropic API Key 无效或缺失。',
      403 => '当前 API Key 没有访问该模型或接口的权限。',
      404 => 'Anthropic API 地址或模型名不存在。',
      429 => 'Anthropic 请求被限流，请稍后再试。',
      >= 500 => 'Anthropic 服务暂时不可用：${message ?? '请稍后重试。'}',
      _ => 'Anthropic 请求失败($statusCode)：${message ?? '未知错误'}',
    };
  }
}
