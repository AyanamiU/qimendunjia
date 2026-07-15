import 'package:flutter_test/flutter_test.dart';
import 'package:qimen/core/theme/app_theme.dart';
import 'package:qimen/models/ai_settings.dart';

void main() {
  test('defaults include theme seed color', () {
    final settings = AiSettings.defaults();

    expect(settings.themeSeedColorValue, AppTheme.defaultSeedColorValue);
  });

  test('fromJson uses default theme seed color for old settings', () {
    final settings = AiSettings.fromJson(const {
      'provider': 'mock',
      'baseUrl': 'https://example.com',
      'apiKey': 'key',
      'model': 'model',
      'systemPrompt': 'prompt',
      'maxTokens': 1024,
    });

    expect(settings.themeSeedColorValue, AppTheme.defaultSeedColorValue);
  });

  test('toJson persists theme seed color', () {
    final settings = AiSettings.defaults().copyWith(themeSeedColorValue: 0xFF1565C0);

    expect(settings.toJson()['themeSeedColorValue'], 0xFF1565C0);
  });

  test('copyWith updates theme seed color', () {
    final settings = AiSettings.defaults().copyWith(themeSeedColorValue: 0xFF2E7D32);

    expect(settings.themeSeedColorValue, 0xFF2E7D32);
  });
}
