import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home/home_controller.dart';
import 'chat_input_bar.dart';
import 'message_bubble.dart';

class AiChatPanel extends StatelessWidget {
  const AiChatPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('AI 解盘', style: Theme.of(context).textTheme.titleLarge),
            ),
            Chip(label: Text(_providerLabel(controller.settings.provider.name))),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: controller.messages.isEmpty
              ? const _EmptyChatHint()
              : ListView.separated(
                  itemCount: controller.messages.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) => MessageBubble(message: controller.messages[index]),
                ),
        ),
        if (controller.isLoading) const LinearProgressIndicator(),
        const SizedBox(height: 8),
        ChatInputBar(
          enabled: !controller.isLoading,
          onSubmitted: controller.sendInterpretation,
        ),
      ],
    );
  }

  String _providerLabel(String provider) {
    return switch (provider) {
      'anthropic' => 'Anthropic',
      'openAiCompatible' => 'OpenAI 兼容',
      _ => 'Mock',
    };
  }
}

class _EmptyChatHint extends StatelessWidget {
  const _EmptyChatHint();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        '填写盘面后点击“生成解盘”，或直接输入追问。\n默认 Mock 模式无需 API Key。',
        textAlign: TextAlign.center,
      ),
    );
  }
}
