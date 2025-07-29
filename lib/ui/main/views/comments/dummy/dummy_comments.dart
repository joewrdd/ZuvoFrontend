import 'package:zuvo/utils/constants/images.dart';

class CommentModel {
  final String id;
  final String username;
  final String userAvatar;
  final String timeAgo;
  final String message;
  final int likes;
  final bool isLiked;
  final List<ReplyModel> replies;
  final bool showReplies;

  CommentModel({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.timeAgo,
    required this.message,
    required this.likes,
    this.isLiked = false,
    this.replies = const [],
    this.showReplies = false,
  });

  CommentModel copyWith({
    String? id,
    String? username,
    String? userAvatar,
    String? timeAgo,
    String? message,
    int? likes,
    bool? isLiked,
    List<ReplyModel>? replies,
    bool? showReplies,
  }) {
    return CommentModel(
      id: id ?? this.id,
      username: username ?? this.username,
      userAvatar: userAvatar ?? this.userAvatar,
      timeAgo: timeAgo ?? this.timeAgo,
      message: message ?? this.message,
      likes: likes ?? this.likes,
      isLiked: isLiked ?? this.isLiked,
      replies: replies ?? this.replies,
      showReplies: showReplies ?? this.showReplies,
    );
  }
}

class ReplyModel {
  final String id;
  final String username;
  final String userAvatar;
  final String timeAgo;
  final String message;
  final int likes;
  final bool isLiked;
  final String? replyingTo; // Username being replied to

  ReplyModel({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.timeAgo,
    required this.message,
    required this.likes,
    this.isLiked = false,
    this.replyingTo,
  });
}

class DummyComments {
  static List<CommentModel> getDummyComments() {
    return [
      CommentModel(
        id: '1',
        username: 'mercedes_lover',
        userAvatar: ConstantImages.testUser2,
        timeAgo: '2h',
        message:
            'The AMG line never disappoints. That V8 sound is pure poetry 🔥',
        likes: 247,
        isLiked: false,
        replies: [
          ReplyModel(
            id: 'r1',
            username: 'speed_demon',
            userAvatar: ConstantImages.testUser3,
            timeAgo: '1h',
            message:
                '@mercedes_lover Totally agree! The biturbo setup is incredible',
            likes: 15,
            replyingTo: 'mercedes_lover',
          ),
          ReplyModel(
            id: 'r2',
            username: 'luxury_rides',
            userAvatar: ConstantImages.testUser4,
            timeAgo: '45m',
            message: '@mercedes_lover Nothing beats that AMG exhaust note',
            likes: 8,
            replyingTo: 'mercedes_lover',
          ),
          ReplyModel(
            id: 'r3',
            username: 'car_enthusiast92',
            userAvatar: ConstantImages.testUser5,
            timeAgo: '30m',
            message:
                '@speed_demon Have you driven the new C63? Insane acceleration',
            likes: 12,
            replyingTo: 'speed_demon',
          ),
        ],
      ),
      CommentModel(
        id: '2',
        username: 'automotive_pro',
        userAvatar: ConstantImages.testUser6,
        timeAgo: '4h',
        message:
            'German engineering at its finest. The attention to detail in the interior is unmatched',
        likes: 156,
        isLiked: true,
        replies: [
          ReplyModel(
            id: 'r4',
            username: 'tech_car_guy',
            userAvatar: ConstantImages.testUser7,
            timeAgo: '3h',
            message:
                '@automotive_pro The MBUX system is light years ahead of competitors',
            likes: 23,
            replyingTo: 'automotive_pro',
          ),
        ],
      ),
      CommentModel(
        id: '3',
        username: 'benz_collector',
        userAvatar: ConstantImages.testUser1,
        timeAgo: '6h',
        message:
            'This model holds its value incredibly well. Smart investment for any car enthusiast',
        likes: 89,
        isLiked: false,
        replies: [
          ReplyModel(
            id: 'r5',
            username: 'investment_cars',
            userAvatar: ConstantImages.testUser2,
            timeAgo: '5h',
            message:
                '@benz_collector Especially the limited editions. Always appreciate over time',
            likes: 31,
            replyingTo: 'benz_collector',
          ),
          ReplyModel(
            id: 'r6',
            username: 'classic_mercedes',
            userAvatar: ConstantImages.testUser3,
            timeAgo: '4h',
            message:
                '@benz_collector True, but nothing beats driving them. They\'re meant to be enjoyed',
            likes: 19,
            replyingTo: 'benz_collector',
          ),
          ReplyModel(
            id: 'r7',
            username: 'garage_goals',
            userAvatar: ConstantImages.testUser4,
            timeAgo: '3h',
            message:
                '@investment_cars The SLS and AMG GT models are already classics',
            likes: 7,
            replyingTo: 'investment_cars',
          ),
        ],
      ),
      CommentModel(
        id: '4',
        username: 'track_day_hero',
        userAvatar: ConstantImages.testUser5,
        timeAgo: '8h',
        message:
            'Took mine to the Nürburgring last month. Absolutely incredible handling and stability',
        likes: 312,
        isLiked: true,
        replies: [
          ReplyModel(
            id: 'r8',
            username: 'racing_enthusiast',
            userAvatar: ConstantImages.testUser6,
            timeAgo: '7h',
            message:
                '@track_day_hero No way! How did it perform on the carousel?',
            likes: 18,
            replyingTo: 'track_day_hero',
          ),
          ReplyModel(
            id: 'r9',
            username: 'nurburgring_fan',
            userAvatar: ConstantImages.testUser7,
            timeAgo: '6h',
            message: '@track_day_hero Dream track day! What was your lap time?',
            likes: 9,
            replyingTo: 'track_day_hero',
          ),
        ],
      ),
      CommentModel(
        id: '5',
        username: 'luxury_lifestyle',
        userAvatar: ConstantImages.testUser4,
        timeAgo: '12h',
        message:
            'The craftsmanship is outstanding. Every surface feels premium and well-built',
        likes: 198,
        isLiked: false,
        replies: [
          ReplyModel(
            id: 'r10',
            username: 'detail_oriented',
            userAvatar: ConstantImages.testUser2,
            timeAgo: '11h',
            message:
                '@luxury_lifestyle The hand-stitched leather is a work of art',
            likes: 14,
            replyingTo: 'luxury_lifestyle',
          ),
        ],
      ),
      CommentModel(
        id: '6',
        username: 'weekend_driver',
        userAvatar: ConstantImages.testUser3,
        timeAgo: '1d',
        message:
            'Perfect blend of comfort and performance. Daily driveable yet track-ready',
        likes: 67,
        isLiked: true,
        replies: [],
      ),
    ];
  }
}
