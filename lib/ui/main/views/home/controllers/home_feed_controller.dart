import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:zuvo/data/services/interfaces/i_post_repository.dart';
import 'package:zuvo/data/services/interfaces/i_like_repository.dart';
import 'package:zuvo/data/services/interfaces/i_follow_repository.dart';
import 'package:zuvo/data/services/interfaces/i_user_repository.dart';
import 'package:zuvo/ui/main/views/post/repositories/post_interaction_repository.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/ui/main/views/auth/models/user_model.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:zuvo/utils/local_storage/storage.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class HomeFeedController extends GetxController {
  static HomeFeedController get instance => Get.find();

  final IPostRepository _postRepository = Get.find<IPostRepository>();
  final ILikeRepository _likeRepository = Get.find<ILikeRepository>();
  final IFollowRepository _followRepository = Get.find<IFollowRepository>();
  final IUserRepository _userRepository = Get.find<IUserRepository>();
  final PostInteractionRepository _postInteractionRepo =
      PostInteractionRepository.instance;

  AuthController get _authController => Get.find<AuthController>();
  final _localStorage = LocalStorage.instance();

  //----- Core State Management -----
  final RxList<PostModel> _feedPosts = <PostModel>[].obs;
  final RxList<UserModel> _suggestedUsers = <UserModel>[].obs;
  final RxMap<String, CarouselSliderController> _carouselControllers =
      <String, CarouselSliderController>{}.obs;
  final RxMap<String, int> _currentImageIndexes = <String, int>{}.obs;

  //----- Loading States -----
  final RxBool _isLoading = false.obs;
  final RxBool _isRefreshing = false.obs;
  final RxBool _isLoadingMore = false.obs;
  final RxBool _isLikingPost = false.obs;
  final RxBool _isBookmarkingPost = false.obs;
  final RxBool _isFollowingUser = false.obs;

  //----- Pagination -----
  final RxInt _currentPage = 0.obs;
  final RxBool _hasMorePosts = true.obs;
  final int _postsPerPage = 10;

  //----- Error States -----
  final RxnString _errorMessage = RxnString();
  final RxBool _hasError = false.obs;

  //----- UI State -----
  final RxSet<String> _likedPosts = <String>{}.obs;
  final RxSet<String> _bookmarkedPosts = <String>{}.obs;
  final RxSet<String> _followedUsers = <String>{}.obs;
  final RxMap<String, int> _postLikeCounts = <String, int>{}.obs;
  final RxMap<String, int> _postCommentCounts = <String, int>{}.obs;

  //----- Getters -----
  bool get isLoading => _isLoading.value;
  bool get isRefreshing => _isRefreshing.value;
  bool get isLoadingMore => _isLoadingMore.value;
  bool get isLikingPost => _isLikingPost.value;
  bool get isBookmarkingPost => _isBookmarkingPost.value;
  bool get isFollowingUser => _isFollowingUser.value;

  List<PostModel> get feedPosts => _feedPosts.toList();
  List<UserModel> get suggestedUsers => _suggestedUsers.toList();

  bool get hasMorePosts => _hasMorePosts.value;
  bool get hasError => _hasError.value;
  String? get errorMessage => _errorMessage.value;

  bool get hasData => _feedPosts.isNotEmpty;
  bool get isEmpty => _feedPosts.isEmpty && !isLoading;

  UserModel? get currentUser => _authController.currentUser;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  @override
  void onReady() {
    super.onReady();
    loadInitialFeed();
  }

  void _initializeController() {
    _clearErrors();
    _initializeCarouselControllers();
    _loadCachedData();
    LoggerHelper.info('HomeFeedController initialized');
  }

  void _initializeCarouselControllers() {
    for (var post in _feedPosts) {
      if (!_carouselControllers.containsKey(post.id)) {
        _carouselControllers[post.id] = CarouselSliderController();
        _currentImageIndexes[post.id] = 0;
      }
    }
  }

  //----- Feed Loading -----
  Future<void> loadInitialFeed() async {
    try {
      _setLoading(true);
      _clearErrors();
      _currentPage.value = 0;

      int attempts = 0;
      while (_authController.currentUser == null && attempts < 20) {
        await Future.delayed(const Duration(milliseconds: 100));
        attempts++;
      }

      if (_authController.currentUser == null) {
        LoggerHelper.error('Current user not available for feed loading');
        _setLoading(false);
        return;
      }

      await Future.wait([
        _loadFeedPosts(),
        _loadSuggestedUsers(),
        _loadUserPreferences(),
      ]);

      _setLoading(false);
      LoggerHelper.info('Initial feed loaded successfully');
    } catch (e) {
      _setLoading(false);
      _handleError('Failed to load feed', e);
    }
  }

  Future<void> _loadFeedPosts() async {
    try {
      // CRITICAL: Don't load feed without a current user
      final currentUserId = _authController.currentUser?.id;
      if (currentUserId == null) {
        LoggerHelper.error('Cannot load feed - no current user ID');
        return;
      }

      final response = await _postRepository.getPosts(
        skip: _currentPage.value * _postsPerPage,
        limit: _postsPerPage,
      );

      List<PostModel> allPosts = [];

      if (response is List) {
        allPosts =
            (response)
                .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
                .toList();
      } else if (response['posts'] != null) {
        allPosts =
            (response['posts'] as List)
                .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
                .toList();
      }

      // Filter out current user's own posts (case-insensitive comparison)
      final posts =
          allPosts
              .where(
                (post) =>
                    post.userId.toLowerCase() != currentUserId.toLowerCase(),
              )
              .toList();

      // Debug: Log any posts that belong to current user
      final ownPosts =
          allPosts
              .where(
                (post) =>
                    post.userId.toLowerCase() == currentUserId.toLowerCase(),
              )
              .toList();
      if (ownPosts.isNotEmpty) {
        LoggerHelper.info(
          'Filtered out ${ownPosts.length} of current user\'s own posts',
        );
      }

      LoggerHelper.info(
        'Feed filtering: Total posts: ${allPosts.length}, Current user ID: $currentUserId, Filtered posts: ${posts.length}',
      );

      if (posts.isNotEmpty) {
        if (_currentPage.value == 0) {
          _feedPosts.assignAll(posts);
        } else {
          _feedPosts.addAll(posts);
        }

        _postInteractionRepo.updatePosts(posts);

        for (final post in posts) {
          if (post.likeCount != null) {
            _postLikeCounts[post.id] = post.likeCount!;
          }
          if (post.commentCount != null) {
            _postCommentCounts[post.id] = post.commentCount!;
          }
        }

        _hasMorePosts.value = posts.length >= _postsPerPage;
        _initializeCarouselControllers();
        _cacheFeedPosts();

        LoggerHelper.info('Loaded ${posts.length} feed posts');
      }
    } catch (e) {
      LoggerHelper.error('Error loading feed posts', e);
      rethrow;
    }
  }

  Future<void> _loadSuggestedUsers() async {
    try {
      final response = await _userRepository.getRecommendedUsers(limit: 5);

      List<UserModel> users = [];

      if (response is List) {
        users =
            (response)
                .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
                .toList();
      } else if (response is Map<String, dynamic> &&
          response['users'] != null) {
        users =
            (response['users'] as List)
                .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
                .toList();
      }

      if (users.isNotEmpty) {
        // Filter out current user from suggested users
        final currentUserId = _authController.currentUser?.id;
        final filteredUsers =
            users.where((user) => user.id != currentUserId).toList();

        _suggestedUsers.assignAll(filteredUsers);
        LoggerHelper.info(
          'Loaded ${filteredUsers.length} suggested users (filtered from ${users.length})',
        );
      }
    } catch (e) {
      LoggerHelper.error('Error loading suggested users', e);
    }
  }

  Future<void> _loadUserPreferences() async {
    try {
      if (currentUser != null) {
        final futures = [
          _userRepository.getUserLikedPosts(),
          _userRepository.getUserBookmarkedPosts(),
          _userRepository.getUserFollowing(),
        ];

        final results = await Future.wait(futures);

        _likedPosts.addAll(results[0]);
        _bookmarkedPosts.addAll(results[1]);
        _followedUsers.addAll(results[2]);

        _cacheUserPreferences();

        LoggerHelper.info('User preferences loaded from backend');
      }
    } catch (e) {
      LoggerHelper.error('Error loading user preferences from backend', e);

      try {
        final cachedLikes =
            _localStorage.readData<List<dynamic>>('liked_posts') ?? [];
        final cachedBookmarks =
            _localStorage.readData<List<dynamic>>('bookmarked_posts') ?? [];
        final cachedFollows =
            _localStorage.readData<List<dynamic>>('followed_users') ?? [];

        _likedPosts.addAll(cachedLikes.map((e) => e.toString()));
        _bookmarkedPosts.addAll(cachedBookmarks.map((e) => e.toString()));
        _followedUsers.addAll(cachedFollows.map((e) => e.toString()));

        LoggerHelper.info('User preferences loaded from cache as fallback');
      } catch (cacheError) {
        LoggerHelper.error('Error loading cached user preferences', cacheError);
      }
    }
  }

  //----- Pull to Refresh -----
  Future<void> onRefresh() async {
    if (_authController.currentUser == null) {
      LoggerHelper.error('Cannot refresh - no current user');
      return;
    }

    try {
      _setRefreshing(true);
      _currentPage.value = 0;
      await _loadFeedPosts();
      await _loadSuggestedUsers();
      _setRefreshing(false);
    } catch (e) {
      _setRefreshing(false);
      _handleError('Failed to refresh feed', e);
    }
  }

  //----- Load More Posts -----
  Future<void> loadMorePosts() async {
    if (_isLoadingMore.value || !_hasMorePosts.value) return;
    if (_authController.currentUser == null) return;

    try {
      _setLoadingMore(true);
      _currentPage.value++;
      await _loadFeedPosts();
      _setLoadingMore(false);
    } catch (e) {
      _setLoadingMore(false);
      _currentPage.value--;
      _handleError('Failed to load more posts', e);
    }
  }

  //----- Post Interactions -----
  Future<void> togglePostLike(String postId) async {
    if (_isLikingPost.value) return;

    try {
      _setLikingPost(true);
      _clearErrors();

      final isCurrentlyLiked = _likedPosts.contains(postId);
      final currentCount = _postLikeCounts[postId] ?? 0;

      if (isCurrentlyLiked) {
        _likedPosts.remove(postId);
        _postLikeCounts[postId] =
            (currentCount - 1).clamp(0, double.infinity).toInt();
      } else {
        _likedPosts.add(postId);
        _postLikeCounts[postId] = currentCount + 1;
      }

      _updatePostInList(postId, isLiked: !isCurrentlyLiked);

      //----- Call API -----
      final response = await _likeRepository.togglePostLike(postId);

      if (response['like_count'] != null) {
        _postLikeCounts[postId] = response['like_count'];
      }
      if (response['is_liked'] != null) {
        if (response['is_liked']) {
          _likedPosts.add(postId);
        } else {
          _likedPosts.remove(postId);
        }
      }

      _updatePostInList(postId, isLiked: response['is_liked']);
      _cacheUserPreferences();

      _setLikingPost(false);
      LoggerHelper.info('Post like toggled: $postId');
    } catch (e) {
      _setLikingPost(false);

      final isCurrentlyLiked = _likedPosts.contains(postId);
      final currentCount = _postLikeCounts[postId] ?? 0;

      if (isCurrentlyLiked) {
        _likedPosts.remove(postId);
        _postLikeCounts[postId] =
            (currentCount - 1).clamp(0, double.infinity).toInt();
      } else {
        _likedPosts.add(postId);
        _postLikeCounts[postId] = currentCount + 1;
      }

      _updatePostInList(postId, isLiked: !isCurrentlyLiked);
      _handleError('Failed to like post', e);
    }
  }

  Future<void> togglePostBookmark(String postId) async {
    if (_isBookmarkingPost.value) return;

    try {
      _setBookmarkingPost(true);
      _clearErrors();

      final isCurrentlyBookmarked = _bookmarkedPosts.contains(postId);

      if (isCurrentlyBookmarked) {
        _bookmarkedPosts.remove(postId);
      } else {
        _bookmarkedPosts.add(postId);
      }

      _cacheUserPreferences();
      _setBookmarkingPost(false);

      final message =
          isCurrentlyBookmarked
              ? 'Removed from bookmarks'
              : 'Added to bookmarks';
      Get.snackbar(
        'Bookmark',
        message,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );

      LoggerHelper.info('Post bookmark toggled: $postId');
    } catch (e) {
      _setBookmarkingPost(false);

      if (_bookmarkedPosts.contains(postId)) {
        _bookmarkedPosts.remove(postId);
      } else {
        _bookmarkedPosts.add(postId);
      }

      _handleError('Failed to bookmark post', e);
    }
  }

  Future<void> sharePost(String postId) async {
    try {
      _clearErrors();
      final response = await _postRepository.getShareLink(postId);

      if (response['share_link'] != null) {
        await HelperFunctions.shareContent(response['share_link']);

        Get.snackbar(
          'Share',
          'Post shared successfully',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );

        LoggerHelper.info('Post shared: $postId');
      }
    } catch (e) {
      _handleError('Failed to share post', e);
    }
  }

  //----- User Interactions -----
  Future<void> toggleFollowUser(String userId) async {
    if (_isFollowingUser.value) return;

    try {
      _setFollowingUser(true);
      _clearErrors();

      final isCurrentlyFollowing = _followedUsers.contains(userId);

      if (isCurrentlyFollowing) {
        _followedUsers.remove(userId);
        await _followRepository.unfollowUser(userId);
      } else {
        _followedUsers.add(userId);
        await _followRepository.followUser(userId);
      }

      _cacheUserPreferences();
      _setFollowingUser(false);

      final message =
          isCurrentlyFollowing ? 'Unfollowed user' : 'Following user';
      Get.snackbar(
        'Follow',
        message,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );

      LoggerHelper.info('User follow toggled: $userId');
    } catch (e) {
      _setFollowingUser(false);

      if (_followedUsers.contains(userId)) {
        _followedUsers.remove(userId);
      } else {
        _followedUsers.add(userId);
      }

      _handleError('Failed to follow user', e);
    }
  }

  //----- Carousel Management -----
  void updateCarouselIndex(String postId, int index) {
    _currentImageIndexes[postId] = index;
  }

  void nextImage(String postId) {
    final controller = _carouselControllers[postId];
    final currentIndex = _currentImageIndexes[postId] ?? 0;
    final post = _feedPosts.firstWhereOrNull((p) => p.id == postId);

    if (controller != null &&
        post != null &&
        currentIndex < post.mediaUrls.length - 1) {
      controller.animateToPage(currentIndex + 1);
    }
  }

  void previousImage(String postId) {
    final controller = _carouselControllers[postId];
    final currentIndex = _currentImageIndexes[postId] ?? 0;

    if (controller != null && currentIndex > 0) {
      controller.animateToPage(currentIndex - 1);
    }
  }

  CarouselSliderController? getCarouselController(String postId) {
    return _carouselControllers[postId];
  }

  int getCurrentImageIndex(String postId) {
    return _currentImageIndexes[postId] ?? 0;
  }

  //----- Helper Methods -----
  bool isPostLiked(String postId) {
    return _postInteractionRepo.isPostLiked(postId);
  }

  bool isPostBookmarked(String postId) {
    return _postInteractionRepo.isPostBookmarked(postId);
  }

  bool isUserFollowed(String userId) {
    return _followedUsers.contains(userId);
  }

  int getPostLikeCount(String postId) {
    return _postInteractionRepo.getPostLikeCount(postId);
  }

  int getPostCommentCount(String postId) {
    return _postInteractionRepo.getPostCommentCount(postId);
  }

  void initializePostCounts(PostModel post) {
    if (post.likeCount != null) {
      _postLikeCounts[post.id] = post.likeCount!;
    }
    if (post.commentCount != null) {
      _postCommentCounts[post.id] = post.commentCount!;
    }
    if (post.isLikedByUser == true) {
      _likedPosts.add(post.id);
    }
  }

  void incrementPostCommentCount(String postId) {
    final currentCount = _postCommentCounts[postId] ?? 0;
    _postCommentCounts[postId] = currentCount + 1;
    _updatePostInList(postId, commentCount: currentCount + 1);
  }

  String getTimeAgo(DateTime createdAt) {
    return HelperFunctions.getTimeAgo(createdAt);
  }

  void _updatePostInList(
    String postId, {
    bool? isLiked,
    int? likeCount,
    int? commentCount,
  }) {
    final index = _feedPosts.indexWhere((post) => post.id == postId);
    if (index != -1) {
      final updatedPost = _feedPosts[index].copyWith(
        isLikedByUser: isLiked,
        likeCount: likeCount,
        commentCount: commentCount,
      );
      _feedPosts[index] = updatedPost;
    }
  }

  //----- Caching -----
  void _cacheFeedPosts() {
    try {
      final postsJson = _feedPosts.map((post) => post.toJson()).toList();
      _localStorage.saveData('cached_feed_posts', postsJson);
    } catch (e) {
      LoggerHelper.error('Error caching feed posts', e);
    }
  }

  void _cacheUserPreferences() {
    try {
      _localStorage.saveData('liked_posts', _likedPosts.toList());
      _localStorage.saveData('bookmarked_posts', _bookmarkedPosts.toList());
      _localStorage.saveData('followed_users', _followedUsers.toList());
    } catch (e) {
      LoggerHelper.error('Error caching user preferences', e);
    }
  }

  void _loadCachedData() {
    try {
      if (_authController.currentUser == null) {
        LoggerHelper.info('Skipping cache load - no current user');
        return;
      }

      final cachedPosts = _localStorage.readData<List<dynamic>>(
        'cached_feed_posts',
      );
      if (cachedPosts != null && _feedPosts.isEmpty) {
        final posts = <PostModel>[];
        for (final item in cachedPosts) {
          if (item != null && item is Map<String, dynamic>) {
            try {
              if (item.containsKey('id') &&
                  item.containsKey('content') &&
                  item.containsKey('user_id') &&
                  item.containsKey('created_at') &&
                  item.containsKey('media_urls') &&
                  item.containsKey('user') &&
                  item['id'] != null &&
                  item['content'] != null &&
                  item['user_id'] != null &&
                  item['user'] != null) {
                posts.add(PostModel.fromJson(item));
              } else {
                continue;
              }
            } catch (e) {
              continue;
            }
          }
        }
        if (posts.isNotEmpty) {
          final currentUserId = _authController.currentUser?.id;
          if (currentUserId == null) return;

          final filteredPosts =
              posts
                  .where(
                    (post) =>
                        post.userId.toLowerCase() !=
                        currentUserId.toLowerCase(),
                  )
                  .toList();

          _feedPosts.assignAll(filteredPosts);
          _initializeCarouselControllers();
          LoggerHelper.info(
            'Loaded ${filteredPosts.length} cached posts (filtered from ${posts.length})',
          );
        } else {
          _localStorage.removeData('cached_feed_posts');
          LoggerHelper.info('Cleared invalid cached posts');
        }
      }
    } catch (e) {
      LoggerHelper.error('Error loading cached data', e);
      try {
        _localStorage.removeData('cached_feed_posts');
        LoggerHelper.info('Cleared corrupted cache data');
      } catch (clearError) {
        LoggerHelper.error('Error clearing cache', clearError);
      }
    }
  }

  //----- Error Handling -----
  void _clearErrors() {
    _hasError.value = false;
    _errorMessage.value = null;
  }

  void _setError(String message) {
    _hasError.value = true;
    _errorMessage.value = message;
  }

  void _handleError(String message, dynamic error) {
    _setError(message);
    LoggerHelper.error('$message: $error');

    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.error.withValues(alpha: 0.1),
      colorText: Get.theme.colorScheme.error,
    );
  }

  //----- Loading State Setters -----
  void _setLoading(bool loading) {
    _isLoading.value = loading;
  }

  void _setRefreshing(bool refreshing) {
    _isRefreshing.value = refreshing;
  }

  void _setLoadingMore(bool loadingMore) {
    _isLoadingMore.value = loadingMore;
  }

  void _setLikingPost(bool liking) {
    _isLikingPost.value = liking;
  }

  void _setBookmarkingPost(bool bookmarking) {
    _isBookmarkingPost.value = bookmarking;
  }

  void _setFollowingUser(bool following) {
    _isFollowingUser.value = following;
  }

  //----- Navigation -----
  void navigateToComments(String postId) {
    LoggerHelper.info('Navigating to comments for post: $postId');
  }

  void navigateToProfile(String userId) {
    LoggerHelper.info('Navigating to profile: $userId');
  }

  //----- Clear All Data (for logout) -----
  void clearAllData() {
    _feedPosts.clear();
    _suggestedUsers.clear();
    _carouselControllers.clear();
    _currentImageIndexes.clear();
    _likedPosts.clear();
    _bookmarkedPosts.clear();
    _followedUsers.clear();
    _postLikeCounts.clear();
    _postCommentCounts.clear();
    _currentPage.value = 0;
    _hasMorePosts.value = true;
    _clearErrors();
    LoggerHelper.info('HomeFeedController data cleared');
  }

  //----- Cleanup -----
  @override
  void onClose() {
    for (var controller in _carouselControllers.values) {
      try {
        controller.stopAutoPlay();
      } catch (_) {}
    }
    LoggerHelper.info('HomeFeedController disposed');
    super.onClose();
  }
}
