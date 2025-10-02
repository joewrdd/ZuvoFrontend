import '../../../../../utils/enums/enums.dart';
import '../../auth/models/user_model.dart';

class LikeModel {
  final String id;
  final String userId;
  final String likeableId;
  final LikeableType likeableType;
  final DateTime createdAt;
  final UserModel? user;

  LikeModel({
    required this.id,
    required this.userId,
    required this.likeableId,
    required this.likeableType,
    required this.createdAt,
    this.user,
  });

  static LikeModel empty() => LikeModel(
    id: '',
    userId: '',
    likeableId: '',
    likeableType: LikeableType.post,
    createdAt: DateTime.now(),
  );

  bool get isPostLike => likeableType == LikeableType.post;

  bool get isCommentLike => likeableType == LikeableType.comment;

  factory LikeModel.fromJson(Map<String, dynamic> json) => LikeModel(
    id: json['id'] as String,
    userId: json['user_id'] as String,
    likeableId: json['likeable_id'] as String,
    likeableType: LikeableTypeExtension.fromString(
      json['likeable_type'] as String,
    ),
    createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
    user:
        json['user'] != null
            ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
            : null,
  );

  Map<String, dynamic> toJson() => {
    'likeable_id': likeableId,
    'likeable_type': likeableType.value,
  };

  LikeModel copyWith({
    String? id,
    String? userId,
    String? likeableId,
    LikeableType? likeableType,
    DateTime? createdAt,
    UserModel? user,
  }) {
    return LikeModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      likeableId: likeableId ?? this.likeableId,
      likeableType: likeableType ?? this.likeableType,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
    );
  }
}
