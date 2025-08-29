enum BotMode { buddy, recommendation }

enum BotStatus { active, inactive, disabled }

enum ConversationStatus { active, archived, deleted }

enum MessageRole { user, assistant, system }

enum MessageStatus { sent, delivered, failed, edited }

enum PostType { text, image, video, mixed }

enum PostVisibility { public, private, friendsOnly }

enum FollowStatus { pending, accepted }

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
      case PostVisibility.public:
        return 'public';
      case PostVisibility.private:
        return 'private';
      case PostVisibility.friendsOnly:
        return 'friends_only';
    }
  }

  static PostVisibility fromString(String value) {
    switch (value) {
      case 'public':
        return PostVisibility.public;
      case 'private':
        return PostVisibility.private;
      case 'friends_only':
        return PostVisibility.friendsOnly;
      default:
        return PostVisibility.public;
    }
  }
}

extension FollowStatusExtension on FollowStatus {
  String get value {
    switch (this) {
      case FollowStatus.pending:
        return 'pending';
      case FollowStatus.accepted:
        return 'accepted';
    }
  }

  static FollowStatus fromString(String value) {
    switch (value) {
      case 'pending':
        return FollowStatus.pending;
      case 'accepted':
        return FollowStatus.accepted;
      default:
        return FollowStatus.pending;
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
