import '../../auth/models/user_model.dart';

class CommentModel {
  final String id;
  final String postId;
  final String userId;
  final String? parentCommentId;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final UserModel? user;
  final int? likeCount;
  final bool? isLikedByUser;
  final List<CommentModel>? replies;

  CommentModel({
    required this.id,
    required this.postId,
    required this.userId,
    this.parentCommentId,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.user,
    this.likeCount,
    this.isLikedByUser,
    this.replies,
  });

  static CommentModel empty() => CommentModel(
    id: '',
    postId: '',
    userId: '',
    content: '',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  bool get isReply => parentCommentId != null;

  bool get hasReplies => replies != null && replies!.isNotEmpty;

  bool get isDeleted => deletedAt != null;

  factory CommentModel.fromJson(Map<String, dynamic> json) => CommentModel(
    id: json['id'] as String,
    postId: json['post_id'] as String,
    userId: json['user_id'] as String,
    parentCommentId: json['parent_comment_id'] as String?,
    content: json['content'] as String,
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
    likeCount: json['like_count'] as int?,
    isLikedByUser: json['is_liked_by_user'] as bool?,
    replies:
        json['replies'] != null
            ? (json['replies'] as List)
                .map(
                  (reply) =>
                      CommentModel.fromJson(reply as Map<String, dynamic>),
                )
                .toList()
            : null,
  );

  Map<String, dynamic> toJson() => {
    'post_id': postId,
    'content': content,
    'parent_comment_id': parentCommentId,
  };

  CommentModel copyWith({
    String? id,
    String? postId,
    String? userId,
    String? parentCommentId,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    UserModel? user,
    int? likeCount,
    bool? isLikedByUser,
    List<CommentModel>? replies,
  }) {
    return CommentModel(
      id: id ?? this.id,
      postId: postId ?? this.postId,
      userId: userId ?? this.userId,
      parentCommentId: parentCommentId ?? this.parentCommentId,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      user: user ?? this.user,
      likeCount: likeCount ?? this.likeCount,
      isLikedByUser: isLikedByUser ?? this.isLikedByUser,
      replies: replies ?? this.replies,
    );
  }
}
