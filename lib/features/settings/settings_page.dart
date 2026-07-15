import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../models/ai_settings.dart';
import '../home/home_controller.dart';
import 'model_config_form.dart';
import 'prompt_template_editor.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late AiSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = context.read<HomeController>().settings;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('设置')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ModelConfigForm(
            settings: _settings,
            onChanged: (settings) => setState(() => _settings = settings),
          ),
          const SizedBox(height: 12),
          PromptTemplateEditor(
            value: _settings.systemPrompt,
            onChanged: (value) => setState(() => _settings = _settings.copyWith(systemPrompt: value)),
          ),
          const SizedBox(height: 12),
          _ThemeColorCard(
            selectedColorValue: _settings.themeSeedColorValue,
            onChanged: (value) => setState(() => _settings = _settings.copyWith(themeSeedColorValue: value)),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                '安全提示：MVP 会把 API Key 保存在本机偏好设置中，适合个人本地试用。生产环境建议使用自建后端代理保存供应商 Key，并由客户端调用自己的后端。',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save),
            label: const Text('保存设置'),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    await context.read<HomeController>().saveSettings(_settings);
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('设置已保存')));
    Navigator.of(context).pop();
  }
}

class _ThemeColorCard extends StatelessWidget {
  const _ThemeColorCard({required this.selectedColorValue, required this.onChanged});

  static const _colors = <_ThemeColorOption>[
    _ThemeColorOption('玄木棕', AppTheme.defaultSeedColorValue),
    _ThemeColorOption('青蓝', 0xFF1565C0),
    _ThemeColorOption('翠绿', 0xFF2E7D32),
    _ThemeColorOption('紫微', 0xFF6A1B9A),
    _ThemeColorOption('朱砂', 0xFFC62828),
    _ThemeColorOption('青碧', 0xFF00897B),
  ];

  final int selectedColorValue;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('主题颜色', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final option in _colors)
                  ChoiceChip(
                    selected: selectedColorValue == option.value,
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: Color(option.value),
                            shape: BoxShape.circle,
                            border: Border.all(color: colorScheme.outlineVariant),
                          ),
                          child: const SizedBox.square(dimension: 14),
                        ),
                        const SizedBox(width: 8),
                        Text(option.label),
                      ],
                    ),
                    onSelected: (_) => onChanged(option.value),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeColorOption {
  const _ThemeColorOption(this.label, this.value);

  final String label;
  final int value;
}
