import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qimen/features/ai_chat/message_bubble.dart';
import 'package:qimen/models/ai_message.dart';

void main() {
  testWidgets('assistant messages render markdown text', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MessageBubble(
            message: AiMessage.assistant('**重点**\n\n- 值符临宫'),
          ),
        ),
      ),
    );

    expect(find.text('重点'), findsOneWidget);
    expect(find.text('值符临宫'), findsOneWidget);
    expect(find.textContaining('**重点**'), findsNothing);
  });

  testWidgets('user messages remain plain selectable text', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MessageBubble(message: AiMessage.user('**不要渲染**')),
        ),
      ),
    );

    expect(find.text('**不要渲染**'), findsOneWidget);
    expect(find.byType(SelectableText), findsOneWidget);
  });

  testWidgets('error messages remain plain selectable text', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MessageBubble(message: AiMessage.assistant('**请求失败**', isError: true)),
        ),
      ),
    );

    expect(find.text('**请求失败**'), findsOneWidget);
    expect(find.byType(SelectableText), findsOneWidget);
  });
}
