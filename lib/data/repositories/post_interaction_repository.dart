import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/data/services/interfaces/i_like_repository.dart';
import 'package:zuvo/utils/logging/logger.dart';

class PostInteractionRepository extends GetxService {
  static PostInteractionRepository get instance => Get.find();

  ILikeRepository get _likeRepo => Get.find<ILikeRepository>();

  final RxMap<String, PostModel> _postCache = <String, PostModel>{}.obs;
  final RxSet<String> _likedPosts = <String>{}.obs;
  final RxSet<String> _bookmarkedPosts = <String>{}.obs;
  final RxMap<String, int> _postLikeCounts = <String, int>{}.obs;
  final RxMap<String, int> _postCommentCounts = <String, int>{}.obs;

  void updatePost(PostModel post) {
    _postCache[post.id] = post;

    if (post.likeCount != null) {
      _postLikeCounts[post.id] = post.likeCount!;
    }
    if (post.commentCount != null) {
      _postCommentCounts[post.id] = post.commentCount!;
    }
    if (post.isLikedByUser == true) {
      _likedPosts.add(post.id);
    } else {
      _likedPosts.remove(post.id);
    }
  }

  int getPostLikeCount(String postId) {
    if (_postLikeCounts.containsKey(postId)) {
      return _postLikeCounts[postId]!;
    }

    final cachedPost = _postCache[postId];
    if (cachedPost?.likeCount != null) {
      _postLikeCounts[postId] = cachedPost!.likeCount!;
      return cachedPost.likeCount!;
    }

    return 0;
  }

  int getPostCommentCount(String postId) {
    if (_postCommentCounts.containsKey(postId)) {
      return _postCommentCounts[postId]!;
    }

    final cachedPost = _postCache[postId];
    if (cachedPost?.commentCount != null) {
      _postCommentCounts[postId] = cachedPost!.commentCount!;
      return cachedPost.commentCount!;
    }

    return 0;
  }

  bool isPostLiked(String postId) {
    if (_likedPosts.contains(postId)) {
      return true;
    }

    final cachedPost = _postCache[postId];
    if (cachedPost?.isLikedByUser == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_likedPosts.contains(postId)) {
          _likedPosts.add(postId);
        }
      });
      return true;
    }

    return false;
  }

  bool isPostBookmarked(String postId) {
    return _bookmarkedPosts.contains(postId);
  }

  Future<void> togglePostLike(String postId) async {
    try {
      final isCurrentlyLiked = isPostLiked(postId);
      final currentCount = getPostLikeCount(postId);

      if (isCurrentlyLiked) {
        _likedPosts.remove(postId);
        _postLikeCounts[postId] =
            (currentCount - 1).clamp(0, double.infinity).toInt();
      } else {
        _likedPosts.add(postId);
        _postLikeCounts[postId] = currentCount + 1;
      }

      if (_postCache.containsKey(postId)) {
        final post = _postCache[postId]!;
        _postCache[postId] = post.copyWith(
          isLikedByUser: !isCurrentlyLiked,
          likeCount: _postLikeCounts[postId],
        );
      }

      final response = await _likeRepo.togglePostLike(postId);

      if (response['like_count'] != null) {
        _postLikeCounts[postId] = response['like_count'];
      }
      if (response['is_liked'] != null) {
        final serverIsLiked = response['is_liked'] as bool;
        if (serverIsLiked) {
          _likedPosts.add(postId);
        } else {
          _likedPosts.remove(postId);
        }
      }
    } catch (e) {
      LoggerHelper.error('Failed to toggle post like: $e');
      final isCurrentlyLiked = isPostLiked(postId);
      final currentCount = getPostLikeCount(postId);

      if (isCurrentlyLiked) {
        _likedPosts.remove(postId);
        _postLikeCounts[postId] =
            (currentCount - 1).clamp(0, double.infinity).toInt();
      } else {
        _likedPosts.add(postId);
        _postLikeCounts[postId] = currentCount + 1;
      }
    }
  }

  Future<void> togglePostBookmark(String postId) async {
    try {
      if (_bookmarkedPosts.contains(postId)) {
        _bookmarkedPosts.remove(postId);
      } else {
        _bookmarkedPosts.add(postId);
      }

      LoggerHelper.info('Post bookmark toggled: $postId');
    } catch (e) {
      LoggerHelper.error('Failed to toggle post bookmark: $e');
    }
  }

  Future<void> sharePost(String postId) async {
    try {
      LoggerHelper.info('Post shared: $postId');
    } catch (e) {
      LoggerHelper.error('Failed to share post: $e');
    }
  }

  void incrementPostCommentCount(String postId) {
    final currentCount = getPostCommentCount(postId);
    _postCommentCounts[postId] = currentCount + 1;

    if (_postCache.containsKey(postId)) {
      final post = _postCache[postId]!;
      _postCache[postId] = post.copyWith(commentCount: currentCount + 1);
    }
  }

  void clearCache() {
    _postCache.clear();
    _likedPosts.clear();
    _bookmarkedPosts.clear();
    _postLikeCounts.clear();
    _postCommentCounts.clear();
  }

  void updatePosts(List<PostModel> posts) {
    for (final post in posts) {
      updatePost(post);
    }
  }

  PostModel? getCachedPost(String postId) {
    return _postCache[postId];
  }

  bool isPostCached(String postId) {
    return _postCache.containsKey(postId);
  }
}
