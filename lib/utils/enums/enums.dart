enum BotMode { buddy, recommendation }

enum BotStatus { active, inactive, disabled }

enum ConversationStatus { active, archived, deleted }

enum MessageRole { user, assistant, system }

enum MessageStatus { sent, delivered, failed, edited }

enum PostType { text, image, video, mixed }

enum PostVisibility { PUBLIC, FRIENDS_ONLY, PRIVATE }

enum FollowStatus { PENDING, ACCEPTED, REJECTED }

enum LikeableType { post, comment }

enum NotificationType {
  followRequest,
  followAccepted,
  postLiked,
  commentLiked,
  postCommented,
  commentReplied,
  botMessage,
  conversationStarted,
}

enum AnalyticsEventType {
  conversationStarted,
  messageSent,
  messageReceived,
  conversationEnded,
  botCreated,
  botUpdated,
  errorOccurred,
}

enum AvatarType { limited, hot, almostGone, normal }

extension BotModeExtension on BotMode {
  String get value {
    switch (this) {
      case BotMode.buddy:
        return 'buddy';
      case BotMode.recommendation:
        return 'recommendation';
    }
  }

  static BotMode fromString(String value) {
    switch (value) {
      case 'buddy':
        return BotMode.buddy;
      case 'recommendation':
        return BotMode.recommendation;
      default:
        return BotMode.buddy;
    }
  }
}

extension BotStatusExtension on BotStatus {
  String get value {
    switch (this) {
      case BotStatus.active:
        return 'active';
      case BotStatus.inactive:
        return 'inactive';
      case BotStatus.disabled:
        return 'disabled';
    }
  }

  static BotStatus fromString(String value) {
    switch (value) {
      case 'active':
        return BotStatus.active;
      case 'inactive':
        return BotStatus.inactive;
      case 'disabled':
        return BotStatus.disabled;
      default:
        return BotStatus.active;
    }
  }
}

extension ConversationStatusExtension on ConversationStatus {
  String get value {
    switch (this) {
      case ConversationStatus.active:
        return 'active';
      case ConversationStatus.archived:
        return 'archived';
      case ConversationStatus.deleted:
        return 'deleted';
    }
  }

  static ConversationStatus fromString(String value) {
    switch (value) {
      case 'active':
        return ConversationStatus.active;
      case 'archived':
        return ConversationStatus.archived;
      case 'deleted':
        return ConversationStatus.deleted;
      default:
        return ConversationStatus.active;
    }
  }
}

extension MessageRoleExtension on MessageRole {
  String get value {
    switch (this) {
      case MessageRole.user:
        return 'user';
      case MessageRole.assistant:
        return 'assistant';
      case MessageRole.system:
        return 'system';
    }
  }

  static MessageRole fromString(String value) {
    switch (value) {
      case 'user':
        return MessageRole.user;
      case 'assistant':
        return MessageRole.assistant;
      case 'system':
        return MessageRole.system;
      default:
        return MessageRole.user;
    }
  }
}

extension PostTypeExtension on PostType {
  String get value {
    switch (this) {
      case PostType.text:
        return 'text';
      case PostType.image:
        return 'image';
      case PostType.video:
        return 'video';
      case PostType.mixed:
        return 'mixed';
    }
  }

  static PostType fromString(String value) {
    switch (value) {
      case 'text':
        return PostType.text;
      case 'image':
        return PostType.image;
      case 'video':
        return PostType.video;
      case 'mixed':
        return PostType.mixed;
      default:
        return PostType.text;
    }
  }
}

extension PostVisibilityExtension on PostVisibility {
  String get value {
    switch (this) {
      case PostVisibility.PUBLIC:
        return 'PUBLIC';
      case PostVisibility.PRIVATE:
        return 'PRIVATE';
      case PostVisibility.FRIENDS_ONLY:
        return 'FRIENDS_ONLY';
    }
  }

  static PostVisibility fromString(String value) {
    switch (value) {
      case 'PUBLIC':
        return PostVisibility.PUBLIC;
      case 'PRIVATE':
        return PostVisibility.PRIVATE;
      case 'FRIENDS_ONLY':
        return PostVisibility.FRIENDS_ONLY;
      default:
        return PostVisibility.PUBLIC;
    }
  }
}

extension FollowStatusExtension on FollowStatus {
  String get value {
    switch (this) {
      case FollowStatus.PENDING:
        return 'PENDING';
      case FollowStatus.ACCEPTED:
        return 'ACCEPTED';
      case FollowStatus.REJECTED:
        return 'REJECTED';
    }
  }

  static FollowStatus fromString(String value) {
    switch (value) {
      case 'PENDING':
        return FollowStatus.PENDING;
      case 'ACCEPTED':
        return FollowStatus.ACCEPTED;
      case 'REJECTED':
        return FollowStatus.REJECTED;
      default:
        return FollowStatus.PENDING;
    }
  }
}

extension LikeableTypeExtension on LikeableType {
  String get value {
    switch (this) {
      case LikeableType.post:
        return 'post';
      case LikeableType.comment:
        return 'comment';
    }
  }

  static LikeableType fromString(String value) {
    switch (value) {
      case 'post':
        return LikeableType.post;
      case 'comment':
        return LikeableType.comment;
      default:
        return LikeableType.post;
    }
  }
}
