import 'package:flutter/material.dart';

class PromptTemplateEditor extends StatelessWidget {
  const PromptTemplateEditor({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('系统提示词', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: value,
              minLines: 6,
              maxLines: 12,
              decoration: const InputDecoration(
                alignLabelWithHint: true,
                labelText: '人设 / 解盘要求',
              ),
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
