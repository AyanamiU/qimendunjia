import 'package:flutter/material.dart';

class ChatInputBar extends StatefulWidget {
  const ChatInputBar({
    super.key,
    required this.onSubmitted,
    this.enabled = true,
  });

  final ValueChanged<String> onSubmitted;
  final bool enabled;

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            enabled: widget.enabled,
            minLines: 1,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: '追问 / 留空则生成解盘',
            ),
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(width: 8),
        FilledButton.icon(
          onPressed: widget.enabled ? _submit : null,
          icon: const Icon(Icons.auto_awesome),
          label: const Text('生成解盘'),
        ),
      ],
    );
  }

  void _submit() {
    final text = _controller.text;
    _controller.clear();
    widget.onSubmitted(text);
  }
}
