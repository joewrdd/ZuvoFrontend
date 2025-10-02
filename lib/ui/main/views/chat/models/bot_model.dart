import '../../../../../utils/enums/enums.dart';
import '../../auth/models/user_model.dart';

class BotModel {
  final String id;
  final String userId;
  final String name;
  final BotMode currentMode;
  final BotStatus status;
  final Map<String, dynamic>? buddyPersonality;
  final Map<String, dynamic>? recommendationPersonality;
  final Map<String, dynamic>? buddyPreferences;
  final Map<String, dynamic>? recommendationPreferences;
  final String? buddySystemPrompt;
  final String? recommendationSystemPrompt;
  final int totalConversations;
  final int totalMessages;
  final DateTime? lastInteractionAt;
  final String aiModel;
  final int maxContextLength;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final UserModel? user;

  BotModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.currentMode,
    required this.status,
    this.buddyPersonality,
    this.recommendationPersonality,
    this.buddyPreferences,
    this.recommendationPreferences,
    this.buddySystemPrompt,
    this.recommendationSystemPrompt,
    required this.totalConversations,
    required this.totalMessages,
    this.lastInteractionAt,
    required this.aiModel,
    required this.maxContextLength,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.user,
  });

  static BotModel empty() => BotModel(
    id: '',
    userId: '',
    name: 'AI Assistant',
    currentMode: BotMode.buddy,
    status: BotStatus.active,
    totalConversations: 0,
    totalMessages: 0,
    aiModel: 'deepseek/deepseek-chat-v3-0324',
    maxContextLength: 10,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  bool get isActive => status == BotStatus.active && deletedAt == null;

  bool get isBuddyMode => currentMode == BotMode.buddy;

  bool get isRecommendationMode => currentMode == BotMode.recommendation;

  bool get hasConversations => totalConversations > 0;

  bool get hasMessages => totalMessages > 0;

  factory BotModel.fromJson(Map<String, dynamic> json) => BotModel(
    id: json['id'] as String,
    userId: json['user_id'] as String,
    name: json['name'] as String? ?? 'AI Assistant',
    currentMode: BotModeExtension.fromString(
      json['current_mode'] as String? ?? 'buddy',
    ),
    status: BotStatusExtension.fromString(
      json['status'] as String? ?? 'active',
    ),
    buddyPersonality: json['buddy_personality'] as Map<String, dynamic>?,
    recommendationPersonality:
        json['recommendation_personality'] as Map<String, dynamic>?,
    buddyPreferences: json['buddy_preferences'] as Map<String, dynamic>?,
    recommendationPreferences:
        json['recommendation_preferences'] as Map<String, dynamic>?,
    buddySystemPrompt: json['buddy_system_prompt'] as String?,
    recommendationSystemPrompt: json['recommendation_system_prompt'] as String?,
    totalConversations: json['total_conversations'] as int? ?? 0,
    totalMessages: json['total_messages'] as int? ?? 0,
    lastInteractionAt:
        json['last_interaction_at'] != null
            ? DateTime.parse(json['last_interaction_at'] as String).toUtc()
            : null,
    aiModel: json['ai_model'] as String? ?? 'deepseek/deepseek-chat-v3-0324',
    maxContextLength: json['max_context_length'] as int? ?? 10,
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
    'name': name,
    'current_mode': currentMode.value,
    'status': status.value,
    'buddy_personality': buddyPersonality,
    'recommendation_personality': recommendationPersonality,
    'buddy_preferences': buddyPreferences,
    'recommendation_preferences': recommendationPreferences,
    'buddy_system_prompt': buddySystemPrompt,
    'recommendation_system_prompt': recommendationSystemPrompt,
    'ai_model': aiModel,
    'max_context_length': maxContextLength,
  };

  BotModel copyWith({
    String? id,
    String? userId,
    String? name,
    BotMode? currentMode,
    BotStatus? status,
    Map<String, dynamic>? buddyPersonality,
    Map<String, dynamic>? recommendationPersonality,
    Map<String, dynamic>? buddyPreferences,
    Map<String, dynamic>? recommendationPreferences,
    String? buddySystemPrompt,
    String? recommendationSystemPrompt,
    int? totalConversations,
    int? totalMessages,
    DateTime? lastInteractionAt,
    String? aiModel,
    int? maxContextLength,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    UserModel? user,
  }) {
    return BotModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      currentMode: currentMode ?? this.currentMode,
      status: status ?? this.status,
      buddyPersonality: buddyPersonality ?? this.buddyPersonality,
      recommendationPersonality:
          recommendationPersonality ?? this.recommendationPersonality,
      buddyPreferences: buddyPreferences ?? this.buddyPreferences,
      recommendationPreferences:
          recommendationPreferences ?? this.recommendationPreferences,
      buddySystemPrompt: buddySystemPrompt ?? this.buddySystemPrompt,
      recommendationSystemPrompt:
          recommendationSystemPrompt ?? this.recommendationSystemPrompt,
      totalConversations: totalConversations ?? this.totalConversations,
      totalMessages: totalMessages ?? this.totalMessages,
      lastInteractionAt: lastInteractionAt ?? this.lastInteractionAt,
      aiModel: aiModel ?? this.aiModel,
      maxContextLength: maxContextLength ?? this.maxContextLength,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      user: user ?? this.user,
    );
  }
}
