import '../../../../../utils/enums/enums.dart';
import '../../auth/models/user_model.dart';

class NotificationModel {
  final String id;
  final String userId;
  final NotificationType type;
  final String title;
  final String message;
  final bool read;
  final String? relatedUserId;
  final String? relatedEntityId;
  final String? relatedEntityType;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;
  final DateTime? expiresAt;
  final UserModel? relatedUser;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.message,
    required this.read,
    this.relatedUserId,
    this.relatedEntityId,
    this.relatedEntityType,
    this.metadata,
    required this.createdAt,
    this.expiresAt,
    this.relatedUser,
  });

  static NotificationModel empty() => NotificationModel(
    id: '',
    userId: '',
    type: NotificationType.followRequest,
    title: '',
    message: '',
    read: false,
    createdAt: DateTime.now(),
  );

  bool get isUnread => !read;

  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);

  bool get hasRelatedUser => relatedUserId != null;

  bool get hasRelatedEntity => relatedEntityId != null;

  bool get isFollowNotification =>
      type == NotificationType.followRequest ||
      type == NotificationType.followAccepted;

  bool get isLikeNotification =>
      type == NotificationType.postLiked ||
      type == NotificationType.commentLiked;

  bool get isCommentNotification =>
      type == NotificationType.postCommented ||
      type == NotificationType.commentReplied;

  bool get isBotNotification => type == NotificationType.botMessage;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        id: json['id'] as String,
        userId: json['user_id'] as String,
        type: _parseNotificationType(json['type'] as String),
        title: json['title'] as String,
        message: json['message'] as String,
        read: json['read'] as bool? ?? false,
        relatedUserId: json['related_user_id'] as String?,
        relatedEntityId: json['related_entity_id'] as String?,
        relatedEntityType: json['related_entity_type'] as String?,
        metadata: json['extra_data'] as Map<String, dynamic>?,
        createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
        expiresAt:
            json['expires_at'] != null
                ? DateTime.parse(json['expires_at'] as String).toLocal()
                : null,
        relatedUser:
            json['related_user'] != null
                ? UserModel.fromJson(
                  json['related_user'] as Map<String, dynamic>,
                )
                : null,
      );

  static NotificationType _parseNotificationType(String typeString) {
    switch (typeString) {
      case 'follow_request':
        return NotificationType.followRequest;
      case 'follow_accepted':
        return NotificationType.followAccepted;
      case 'post_liked':
        return NotificationType.postLiked;
      case 'comment_liked':
        return NotificationType.commentLiked;
      case 'post_commented':
        return NotificationType.postCommented;
      case 'comment_replied':
        return NotificationType.commentReplied;
      case 'bot_message':
        return NotificationType.botMessage;
      case 'conversation_started':
        return NotificationType.conversationStarted;
      default:
        return NotificationType.followRequest;
    }
  }

  String get typeString {
    switch (type) {
      case NotificationType.followRequest:
        return 'follow_request';
      case NotificationType.followAccepted:
        return 'follow_accepted';
      case NotificationType.postLiked:
        return 'post_liked';
      case NotificationType.commentLiked:
        return 'comment_liked';
      case NotificationType.postCommented:
        return 'post_commented';
      case NotificationType.commentReplied:
        return 'comment_replied';
      case NotificationType.botMessage:
        return 'bot_message';
      case NotificationType.conversationStarted:
        return 'conversation_started';
    }
  }

  Map<String, dynamic> toJson() => {
    'type': typeString,
    'title': title,
    'message': message,
    'read': read,
    'related_user_id': relatedUserId,
    'related_entity_id': relatedEntityId,
    'related_entity_type': relatedEntityType,
    'metadata': metadata,
  };

  NotificationModel copyWith({
    String? id,
    String? userId,
    NotificationType? type,
    String? title,
    String? message,
    bool? read,
    String? relatedUserId,
    String? relatedEntityId,
    String? relatedEntityType,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? expiresAt,
    UserModel? relatedUser,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      read: read ?? this.read,
      relatedUserId: relatedUserId ?? this.relatedUserId,
      relatedEntityId: relatedEntityId ?? this.relatedEntityId,
      relatedEntityType: relatedEntityType ?? this.relatedEntityType,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      relatedUser: relatedUser ?? this.relatedUser,
    );
  }
}
