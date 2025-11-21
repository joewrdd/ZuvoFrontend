import '../../../../../utils/enums/enums.dart';
import '../../auth/models/user_model.dart';

class ConversationModel {
  final String id;
  final String userId;
  final String botId;
  final String title;
  final ConversationStatus status;
  final BotMode botType;
  final String? summary;
  final Map<String, dynamic>? contextData;
  final int messageCount;
  final DateTime? lastMessageAt;
  final DateTime? expiresAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final UserModel? user;

  ConversationModel({
    required this.id,
    required this.userId,
    required this.botId,
    required this.title,
    required this.status,
    required this.botType,
    this.summary,
    this.contextData,
    required this.messageCount,
    this.lastMessageAt,
    this.expiresAt,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.user,
  });

  static ConversationModel empty() => ConversationModel(
    id: '',
    userId: '',
    botId: '',
    title: 'New Conversation',
    status: ConversationStatus.active,
    botType: BotMode.buddy,
    messageCount: 0,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  bool get isActive => status == ConversationStatus.active;

  bool get isArchived => status == ConversationStatus.archived;

  bool get isDeleted =>
      status == ConversationStatus.deleted || deletedAt != null;

  bool get hasMessages => messageCount > 0;

  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);

  factory ConversationModel.fromJson(Map<String, dynamic> json) =>
      ConversationModel(
        id: json['id'] as String,
        userId: json['user_id'] as String,
        botId: json['bot_id'] as String,
        title: json['title'] as String? ?? 'New Conversation',
        status: ConversationStatusExtension.fromString(
          json['status'] as String? ?? 'active',
        ),
        botType: BotModeExtension.fromString(
          json['bot_type'] as String? ?? 'buddy',
        ),
        summary: json['summary'] as String?,
        contextData: json['context_data'] as Map<String, dynamic>?,
        messageCount: json['message_count'] as int? ?? 0,
        lastMessageAt:
            json['last_message_at'] != null
                ? DateTime.parse(json['last_message_at'] as String).toUtc()
                : null,
        expiresAt:
            json['expires_at'] != null
                ? DateTime.parse(json['expires_at'] as String).toUtc()
                : null,
        createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
        updatedAt: DateTime.parse(json['updated_at'] as String).toUtc(),
        deletedAt:
            json['deleted_at'] != null
                ? DateTime.parse(json['deleted_at'] as String).toUtc()
                : null,
        user:
            json['user'] != null
                ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
                : null,
      );

  Map<String, dynamic> toJson() => {
    'title': title,
    'status': status.value,
    'summary': summary,
    'context_data': contextData,
  };

  ConversationModel copyWith({
    String? id,
    String? userId,
    String? botId,
    String? title,
    ConversationStatus? status,
    BotMode? botType,
    String? summary,
    Map<String, dynamic>? contextData,
    int? messageCount,
    DateTime? lastMessageAt,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    UserModel? user,
  }) {
    return ConversationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      botId: botId ?? this.botId,
      title: title ?? this.title,
      status: status ?? this.status,
      botType: botType ?? this.botType,
      summary: summary ?? this.summary,
      contextData: contextData ?? this.contextData,
      messageCount: messageCount ?? this.messageCount,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      user: user ?? this.user,
    );
  }
}
