enum AiRole { user, assistant, system }

class AiMessage {
  const AiMessage({
    required this.role,
    required this.content,
    required this.createdAt,
    this.isError = false,
  });

  factory AiMessage.user(String content) {
    return AiMessage(
      role: AiRole.user,
      content: content,
      createdAt: DateTime.now(),
    );
  }

  factory AiMessage.assistant(String content, {bool isError = false}) {
    return AiMessage(
      role: AiRole.assistant,
      content: content,
      createdAt: DateTime.now(),
      isError: isError,
    );
  }

  factory AiMessage.fromJson(Map<String, dynamic> json) {
    return AiMessage(
      role: AiRole.values.firstWhere(
        (role) => role.name == json['role'],
        orElse: () => AiRole.assistant,
      ),
      content: json['content'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
      isError: json['isError'] as bool? ?? false,
    );
  }

  final AiRole role;
  final String content;
  final DateTime createdAt;
  final bool isError;

  Map<String, dynamic> toJson() {
    return {
      'role': role.name,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'isError': isError,
    };
  }
}
