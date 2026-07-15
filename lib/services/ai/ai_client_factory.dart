import '../../models/ai_settings.dart';
import 'ai_client.dart';
import 'anthropic_messages_client.dart';
import 'mock_ai_client.dart';
import 'openai_compatible_client.dart';

class AiClientFactory {
  const AiClientFactory();

  AiClient create(AiProvider provider) {
    return switch (provider) {
      AiProvider.mock => const MockAiClient(),
      AiProvider.anthropic => AnthropicMessagesClient(),
      AiProvider.openAiCompatible => OpenAiCompatibleClient(),
    };
  }
}
