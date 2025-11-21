import '../../../../../utils/enums/enums.dart';
import '../../auth/models/user_model.dart';

class PostModel {
  final String id;
  final String userId;
  final String content;
  final List<String> mediaUrls;
  final PostType postType;
  final PostVisibility visibility;
  final String? location;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final UserModel? user;
  final int? likeCount;
  final int? commentCount;
  final bool? isLikedByUser;

  PostModel({
    required this.id,
    required this.userId,
    required this.content,
    required this.mediaUrls,
    required this.postType,
    required this.visibility,
    this.location,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.user,
    this.likeCount,
    this.commentCount,
    this.isLikedByUser,
  });

  static PostModel empty() => PostModel(
    id: '',
    userId: '',
    content: '',
    mediaUrls: [],
    postType: PostType.text,
    visibility: PostVisibility.PUBLIC,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  bool get hasMedia => mediaUrls.isNotEmpty;

  bool get isDeleted => deletedAt != null;

  bool get isPublic => visibility == PostVisibility.PUBLIC;

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    id: json['id'] as String,
    userId: json['user_id'] as String,
    content: json['content'] as String,
    mediaUrls:
        json['media_urls'] != null
            ? List<String>.from(json['media_urls'] as List)
            : [],
    postType: PostTypeExtension.fromString(
      json['post_type'] as String? ?? 'text',
    ),
    visibility: PostVisibilityExtension.fromString(
      json['visibility'] as String? ?? 'PUBLIC',
    ),
    location: json['location'] as String?,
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
    likeCount: json['like_count'] != null 
        ? int.tryParse(json['like_count'].toString()) ?? 0
        : null,
    commentCount: json['comment_count'] != null 
        ? int.tryParse(json['comment_count'].toString()) ?? 0
        : null,
    isLikedByUser: json['is_liked_by_user'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'content': content,
    'media_urls': mediaUrls,
    'post_type': postType.value,
    'visibility': visibility.value,
    'location': location,
  };

  PostModel copyWith({
    String? id,
    String? userId,
    String? content,
    List<String>? mediaUrls,
    PostType? postType,
    PostVisibility? visibility,
    String? location,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    UserModel? user,
    int? likeCount,
    int? commentCount,
    bool? isLikedByUser,
  }) {
    return PostModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      content: content ?? this.content,
      mediaUrls: mediaUrls ?? this.mediaUrls,
      postType: postType ?? this.postType,
      visibility: visibility ?? this.visibility,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      user: user ?? this.user,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      isLikedByUser: isLikedByUser ?? this.isLikedByUser,
    );
  }
}
