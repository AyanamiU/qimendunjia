import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../models/ai_settings.dart';

class ModelConfigForm extends StatelessWidget {
  const ModelConfigForm({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  final AiSettings settings;
  final ValueChanged<AiSettings> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('模型配置', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            DropdownButtonFormField<AiProvider>(
              initialValue: settings.provider,
              decoration: const InputDecoration(labelText: 'Provider'),
              items: const [
                DropdownMenuItem(value: AiProvider.mock, child: Text('Mock（无需 API Key）')),
                DropdownMenuItem(value: AiProvider.anthropic, child: Text('Anthropic Messages API')),
                DropdownMenuItem(value: AiProvider.openAiCompatible, child: Text('OpenAI Compatible')),
              ],
              onChanged: (provider) {
                if (provider == null) {
                  return;
                }
                onChanged(settings.copyWith(
                  provider: provider,
                  baseUrl: provider == AiProvider.anthropic
                      ? AppConstants.defaultAnthropicBaseUrl
                      : settings.baseUrl,
                  model: provider == AiProvider.anthropic && settings.model.trim().isEmpty
                      ? AppConstants.defaultAnthropicModel
                      : settings.model,
                ));
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: settings.baseUrl,
              decoration: const InputDecoration(
                labelText: 'Base URL / Endpoint',
                helperText: 'Anthropic 填 /v1/messages；OpenAI 兼容通常填 /v1/chat/completions',
              ),
              onChanged: (value) => onChanged(settings.copyWith(baseUrl: value)),
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: settings.apiKey,
              decoration: const InputDecoration(labelText: 'API Key'),
              obscureText: true,
              onChanged: (value) => onChanged(settings.copyWith(apiKey: value)),
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: settings.model,
              decoration: const InputDecoration(labelText: '模型名'),
              onChanged: (value) => onChanged(settings.copyWith(model: value)),
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: settings.maxTokens.toString(),
              decoration: const InputDecoration(labelText: 'Max Tokens'),
              keyboardType: TextInputType.number,
              onChanged: (value) => onChanged(
                settings.copyWith(maxTokens: int.tryParse(value) ?? settings.maxTokens),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
