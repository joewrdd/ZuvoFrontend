import '../../../../../utils/enums/enums.dart';

class ConversationMessageModel {
  final String id;
  final String conversationId;
  final MessageRole role;
  final String content;
  final MessageStatus status;
  final bool edited;
  final String? originalContent;
  final String? modelUsed;
  final int? tokensUsed;
  final int? responseTimeMs;
  final Map<String, dynamic>? messageMetadata;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  ConversationMessageModel({
    required this.id,
    required this.conversationId,
    required this.role,
    required this.content,
    required this.status,
    required this.edited,
    this.originalContent,
    this.modelUsed,
    this.tokensUsed,
    this.responseTimeMs,
    this.messageMetadata,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  static ConversationMessageModel empty() => ConversationMessageModel(
    id: '',
    conversationId: '',
    role: MessageRole.user,
    content: '',
    status: MessageStatus.sent,
    edited: false,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  bool get isUserMessage => role == MessageRole.user;

  bool get isAssistantMessage => role == MessageRole.assistant;

  bool get isSystemMessage => role == MessageRole.system;

  bool get isEdited => edited;

  bool get isSent => status == MessageStatus.sent;

  bool get isDelivered => status == MessageStatus.delivered;

  bool get isFailed => status == MessageStatus.failed;

  bool get isDeleted => deletedAt != null;

  factory ConversationMessageModel.fromJson(Map<String, dynamic> json) =>
      ConversationMessageModel(
        id: json['id'] as String,
        conversationId: json['conversation_id'] as String,
        role: MessageRoleExtension.fromString(json['role'] as String),
        content: json['content'] as String,
        status:
            json['status'] != null
                ? MessageStatus.values.firstWhere(
                  (e) => e.name == json['status'],
                  orElse: () => MessageStatus.sent,
                )
                : MessageStatus.sent,
        edited: json['edited'] as bool? ?? false,
        originalContent: json['original_content'] as String?,
        modelUsed: json['model_used'] as String?,
        tokensUsed: json['tokens_used'] as int?,
        responseTimeMs: json['response_time_ms'] as int?,
        messageMetadata: json['message_metadata'] as Map<String, dynamic>?,
        createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
        updatedAt: DateTime.parse(json['updated_at'] as String).toUtc(),
        deletedAt:
            json['deleted_at'] != null
                ? DateTime.parse(json['deleted_at'] as String).toUtc()
                : null,
      );

  Map<String, dynamic> toJson() => {
    'conversation_id': conversationId,
    'role': role.value,
    'content': content,
    'status': status.name,
    'edited': edited,
    'original_content': originalContent,
    'model_used': modelUsed,
    'tokens_used': tokensUsed,
    'response_time_ms': responseTimeMs,
    'message_metadata': messageMetadata,
  };

  ConversationMessageModel copyWith({
    String? id,
    String? conversationId,
    MessageRole? role,
    String? content,
    MessageStatus? status,
    bool? edited,
    String? originalContent,
    String? modelUsed,
    int? tokensUsed,
    int? responseTimeMs,
    Map<String, dynamic>? messageMetadata,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return ConversationMessageModel(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      role: role ?? this.role,
      content: content ?? this.content,
      status: status ?? this.status,
      edited: edited ?? this.edited,
      originalContent: originalContent ?? this.originalContent,
      modelUsed: modelUsed ?? this.modelUsed,
      tokensUsed: tokensUsed ?? this.tokensUsed,
      responseTimeMs: responseTimeMs ?? this.responseTimeMs,
      messageMetadata: messageMetadata ?? this.messageMetadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}
