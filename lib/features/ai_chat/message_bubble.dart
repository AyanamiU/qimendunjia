import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import '../../models/ai_message.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final AiMessage message;

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == AiRole.user;
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor = message.isError
        ? colorScheme.errorContainer
        : isUser
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest;
    final foregroundColor = message.isError
        ? colorScheme.onErrorContainer
        : isUser
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSurface;
    final renderMarkdown = message.role == AiRole.assistant && !message.isError;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: renderMarkdown
                ? SelectionArea(
                    child: MarkdownBody(
                      data: message.content,
                      selectable: false,
                      styleSheet: _markdownStyleSheet(context, foregroundColor),
                    ),
                  )
                : SelectableText(
                    message.content,
                    style: TextStyle(color: foregroundColor, height: 1.35),
                  ),
          ),
        ),
      ),
    );
  }

  MarkdownStyleSheet _markdownStyleSheet(BuildContext context, Color foregroundColor) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final baseTextStyle = theme.textTheme.bodyMedium?.copyWith(
      color: foregroundColor,
      height: 1.35,
    );
    final codeTextStyle = theme.textTheme.bodyMedium?.copyWith(
      color: foregroundColor,
      fontFamily: 'monospace',
    );

    return MarkdownStyleSheet.fromTheme(theme).copyWith(
      p: baseTextStyle,
      h1: theme.textTheme.headlineSmall?.copyWith(color: foregroundColor),
      h2: theme.textTheme.titleLarge?.copyWith(color: foregroundColor),
      h3: theme.textTheme.titleMedium?.copyWith(color: foregroundColor),
      h4: theme.textTheme.titleSmall?.copyWith(color: foregroundColor),
      h5: theme.textTheme.bodyLarge?.copyWith(color: foregroundColor, fontWeight: FontWeight.w700),
      h6: theme.textTheme.bodyMedium?.copyWith(color: foregroundColor, fontWeight: FontWeight.w700),
      listBullet: baseTextStyle,
      blockquote: baseTextStyle,
      strong: baseTextStyle?.copyWith(fontWeight: FontWeight.w700),
      em: baseTextStyle?.copyWith(fontStyle: FontStyle.italic),
      code: codeTextStyle,
      codeblockDecoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      blockquoteDecoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        border: Border(left: BorderSide(color: colorScheme.outlineVariant, width: 4)),
      ),
      a: baseTextStyle?.copyWith(
        color: colorScheme.primary,
        decoration: TextDecoration.underline,
      ),
    );
  }
}
