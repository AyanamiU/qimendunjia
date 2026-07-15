import '../core/constants/app_constants.dart';
import '../core/theme/app_theme.dart';

enum AiProvider { mock, anthropic, openAiCompatible }

class AiSettings {
  const AiSettings({
    required this.provider,
    required this.baseUrl,
    required this.apiKey,
    required this.model,
    required this.systemPrompt,
    required this.maxTokens,
    required this.themeSeedColorValue,
  });

  factory AiSettings.defaults() {
    return const AiSettings(
      provider: AiProvider.mock,
      baseUrl: AppConstants.defaultAnthropicBaseUrl,
      apiKey: '',
      model: AppConstants.defaultAnthropicModel,
      systemPrompt: AppConstants.defaultSystemPrompt,
      maxTokens: 2048,
      themeSeedColorValue: AppTheme.defaultSeedColorValue,
    );
  }

  factory AiSettings.fromJson(Map<String, dynamic> json) {
    return AiSettings(
      provider: AiProvider.values.firstWhere(
        (provider) => provider.name == json['provider'],
        orElse: () => AiProvider.mock,
      ),
      baseUrl: json['baseUrl'] as String? ?? AppConstants.defaultAnthropicBaseUrl,
      apiKey: json['apiKey'] as String? ?? '',
      model: json['model'] as String? ?? AppConstants.defaultAnthropicModel,
      systemPrompt: json['systemPrompt'] as String? ?? AppConstants.defaultSystemPrompt,
      maxTokens: json['maxTokens'] as int? ?? 2048,
      themeSeedColorValue: json['themeSeedColorValue'] as int? ?? AppTheme.defaultSeedColorValue,
    );
  }

  final AiProvider provider;
  final String baseUrl;
  final String apiKey;
  final String model;
  final String systemPrompt;
  final int maxTokens;
  final int themeSeedColorValue;

  AiSettings copyWith({
    AiProvider? provider,
    String? baseUrl,
    String? apiKey,
    String? model,
    String? systemPrompt,
    int? maxTokens,
    int? themeSeedColorValue,
  }) {
    return AiSettings(
      provider: provider ?? this.provider,
      baseUrl: baseUrl ?? this.baseUrl,
      apiKey: apiKey ?? this.apiKey,
      model: model ?? this.model,
      systemPrompt: systemPrompt ?? this.systemPrompt,
      maxTokens: maxTokens ?? this.maxTokens,
      themeSeedColorValue: themeSeedColorValue ?? this.themeSeedColorValue,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'provider': provider.name,
      'baseUrl': baseUrl,
      'apiKey': apiKey,
      'model': model,
      'systemPrompt': systemPrompt,
      'maxTokens': maxTokens,
      'themeSeedColorValue': themeSeedColorValue,
    };
  }
}
