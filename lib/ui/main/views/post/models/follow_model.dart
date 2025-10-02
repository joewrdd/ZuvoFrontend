import '../../../../../utils/enums/enums.dart';
import '../../auth/models/user_model.dart';

class FollowModel {
  final String id;
  final String followerId;
  final String followingId;
  final FollowStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final UserModel? follower;
  final UserModel? following;

  FollowModel({
    required this.id,
    required this.followerId,
    required this.followingId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.follower,
    this.following,
  });

  static FollowModel empty() => FollowModel(
    id: '',
    followerId: '',
    followingId: '',
    status: FollowStatus.PENDING,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  bool get isPending => status == FollowStatus.PENDING;

  bool get isAccepted => status == FollowStatus.ACCEPTED;

  factory FollowModel.fromJson(Map<String, dynamic> json) => FollowModel(
    id: json['id'] as String,
    followerId: json['follower_id'] as String,
    followingId: json['following_id'] as String,
    status: FollowStatusExtension.fromString(
      json['status'] as String? ?? 'PENDING',
    ),
    createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
    updatedAt: DateTime.parse(json['updated_at'] as String).toUtc(),
    follower:
        json['follower'] != null
            ? UserModel.fromJson(json['follower'] as Map<String, dynamic>)
            : null,
    following:
        json['following'] != null
            ? UserModel.fromJson(json['following'] as Map<String, dynamic>)
            : null,
  );

  Map<String, dynamic> toJson() => {
    'following_id': followingId,
    'status': status.value,
  };

  FollowModel copyWith({
    String? id,
    String? followerId,
    String? followingId,
    FollowStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    UserModel? follower,
    UserModel? following,
  }) {
    return FollowModel(
      id: id ?? this.id,
      followerId: followerId ?? this.followerId,
      followingId: followingId ?? this.followingId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      follower: follower ?? this.follower,
      following: following ?? this.following,
    );
  }
}
