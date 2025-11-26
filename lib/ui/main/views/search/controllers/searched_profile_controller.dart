import 'package:get/get.dart';
import 'package:zuvo/data/services/interfaces/i_user_repository.dart';
import 'package:zuvo/data/services/interfaces/i_follow_repository.dart';
import 'package:zuvo/data/services/interfaces/i_post_repository.dart';
import 'package:zuvo/ui/main/views/auth/models/user_model.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:share_plus/share_plus.dart';

class SearchedProfileController extends GetxController {
  static SearchedProfileController get instance => Get.find();

  final IUserRepository _userRepository = Get.find<IUserRepository>();
  final IFollowRepository _followRepository = Get.find<IFollowRepository>();
  final IPostRepository _postRepository = Get.find<IPostRepository>();

  final Rx<UserModel?> user = Rx<UserModel?>(null);
  final RxString userId = ''.obs;
  final RxString username = ''.obs;

  final RxBool isFollowing = false.obs;
  final RxBool isFollowLoading = false.obs;
  final RxString followStatus = 'not_following'.obs;

  final RxInt followersCount = 0.obs;
  final RxInt followingCount = 0.obs;
  final RxInt postsCount = 0.obs;

  final RxList<PostModel> userPosts = <PostModel>[].obs;
  final RxBool isLoadingPosts = false.obs;
  final RxBool hasMorePosts = true.obs;

  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;

  final RxnString error = RxnString();
  final RxnString followError = RxnString();

  @override
  void onInit() {
    super.onInit();
    final String? userIdParam = Get.parameters['userId'];
    final String? usernameParam = Get.parameters['username'];

    if (userIdParam != null) {
      userId.value = userIdParam;
      loadUserProfile();
    } else if (usernameParam != null) {
      username.value = usernameParam;
      loadUserProfileByUsername();
    }
  }

  Future<void> loadUserProfile() async {
    if (userId.value.isEmpty) return;

    try {
      isLoading.value = true;
      error.value = null;

      await Future.wait([
        _loadUserData(),
        _loadFollowStatus(),
        _loadUserPosts(),
        _loadUserStats(),
      ]);

      LoggerHelper.info('User profile loaded successfully');
    } catch (e) {
      error.value = 'Failed to load user profile';
      LoggerHelper.error('Error loading user profile', e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadUserProfileByUsername() async {
    if (username.value.isEmpty) return;

    try {
      isLoading.value = true;
      error.value = null;

      await _loadUserDataByUsername();

      if (userId.value.isNotEmpty) {
        await Future.wait([
          _loadFollowStatus(),
          _loadUserPosts(),
          _loadUserStats(),
        ]);
      }

      LoggerHelper.info('User profile loaded successfully by username');
    } catch (e) {
      error.value = 'Failed to load user profile';
      LoggerHelper.error('Error loading user profile by username', e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadUserData() async {
    try {
      final response = await _userRepository.getUserById(userId.value);
      user.value = UserModel.fromJson(response);
    } catch (e) {
      LoggerHelper.error('Error loading user data', e);
      rethrow;
    }
  }

  Future<void> _loadUserDataByUsername() async {
    try {
      final response = await _userRepository.getUserByUsername(username.value);
      user.value = UserModel.fromJson(response);
      userId.value = user.value!.id;
    } catch (e) {
      LoggerHelper.error('Error loading user data by username', e);
      rethrow;
    }
  }

  Future<void> _loadFollowStatus() async {
    try {
      final response = await _followRepository.getFollowStatus(userId.value);

      final followStatusEnum = response['follow_status'];
      final isFollowingBool = response['is_following'] ?? false;

      String statusString = 'not_following';
      if (followStatusEnum == 'ACCEPTED') {
        statusString = 'following';
      } else if (followStatusEnum == 'PENDING') {
        statusString = 'pending';
      }

      followStatus.value = statusString;
      isFollowing.value = isFollowingBool;

      LoggerHelper.info(
        'Follow status loaded: ${followStatus.value}, isFollowing: ${isFollowing.value}',
      );
    } catch (e) {
      LoggerHelper.error('Error loading follow status', e);
      followStatus.value = 'not_following';
      isFollowing.value = false;
    }
  }

  Future<void> _loadUserStats() async {
    try {
      final response = await _userRepository.getUserStats(userId.value);

      followersCount.value = response['followers_count'] ?? 0;
      followingCount.value = response['following_count'] ?? 0;
      postsCount.value = response['posts_count'] ?? 0;

      LoggerHelper.info(
        'User stats loaded: Posts: ${postsCount.value}, Followers: ${followersCount.value}, Following: ${followingCount.value}',
      );
    } catch (e) {
      LoggerHelper.error('Error loading user stats', e);
    }
  }

  Future<void> _loadUserPosts() async {
    try {
      isLoadingPosts.value = true;

      final currentUser = user.value;
      if (currentUser != null &&
          currentUser.privateAccount &&
          followStatus.value != 'following') {
        LoggerHelper.info('Private account - posts not accessible');
        userPosts.clear();
        hasMorePosts.value = false;
        return;
      }

      final response = await _postRepository.getPosts(
        userId: userId.value,
        skip: 0,
        limit: 20,
      );

      LoggerHelper.info('Posts response: $response');
      LoggerHelper.info('Response type: ${response.runtimeType}');

      if (response is List) {
        final postList =
            response
                .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
                .toList();

        userPosts.value = postList;
        hasMorePosts.value = postList.length >= 20;

        LoggerHelper.info('Loaded ${postList.length} user posts');
      } else if (response is Map && response['posts'] != null) {
        final postList =
            (response['posts'] as List)
                .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
                .toList();

        userPosts.value = postList;
        hasMorePosts.value = postList.length >= 20;

        LoggerHelper.info('Loaded ${postList.length} user posts');
      } else {
        LoggerHelper.info('No posts found in response');
      }
    } catch (e) {
      LoggerHelper.error('Error loading user posts', e);
      userPosts.clear();
      hasMorePosts.value = false;
    } finally {
      isLoadingPosts.value = false;
    }
  }

  Future<void> toggleFollow() async {
    if (isFollowLoading.value) return;

    try {
      isFollowLoading.value = true;
      followError.value = null;

      if (isFollowing.value || followStatus.value == 'pending') {
        await _followRepository.unfollowUser(userId.value);

        isFollowing.value = false;
        followStatus.value = 'not_following';

        _loadUserStats();

        final currentUser = user.value;
        if (currentUser?.privateAccount == true) {
          userPosts.clear();
          hasMorePosts.value = false;
        }

        LoggerHelper.info('Successfully unfollowed user or canceled request');
      } else {
        try {
          final response = await _followRepository.followUser(userId.value);

          final action = response['action'];
          final status = response['status'];

          String statusString = 'not_following';
          if (status == 'ACCEPTED') {
            statusString = 'following';
          } else if (status == 'PENDING') {
            statusString = 'pending';
          }

          followStatus.value = statusString;

          if (action == 'followed') {
            isFollowing.value = true;
            LoggerHelper.info('Successfully followed user (public account)');

            final currentUser = user.value;
            if (currentUser?.privateAccount == true) {
              _loadUserPosts();
            }
          } else if (action == 'request_sent') {
            isFollowing.value = false;
            LoggerHelper.info('Follow request sent (private account)');
          }

          // Reload stats to get updated counts
          _loadUserStats();
        } catch (followError) {
          final errorMessage = followError.toString().toLowerCase();

          if (errorMessage.contains('already following')) {
            followStatus.value = 'following';
            isFollowing.value = true;
            LoggerHelper.info('User is already being followed');

            _loadFollowStatus();
            _loadUserStats();

            final currentUser = user.value;
            if (currentUser?.privateAccount == true) {
              _loadUserPosts();
            }
          } else if (errorMessage.contains('request already sent') ||
              errorMessage.contains('pending')) {
            followStatus.value = 'pending';
            isFollowing.value = false;
            LoggerHelper.info('Follow request already pending');

            _loadFollowStatus();
            _loadUserStats();
          } else {
            rethrow;
          }
        }
      }
    } catch (e) {
      followError.value = 'Failed to update follow status';
      LoggerHelper.error('Error toggling follow', e);
    } finally {
      isFollowLoading.value = false;
    }
  }

  Future<void> shareProfile() async {
    if (user.value == null) return;

    try {
      final profileUrl = 'https://zuvo.app/profile/${user.value!.username}';
      final shareText =
          'Check out ${user.value!.username}\'s profile on Zuvo!\n\n$profileUrl';

      await Share.share(shareText);

      LoggerHelper.info('Profile shared successfully');
    } catch (e) {
      LoggerHelper.error('Error sharing profile', e);
    }
  }

  Future<void> refreshProfile() async {
    try {
      isRefreshing.value = true;
      await loadUserProfile();
    } finally {
      isRefreshing.value = false;
    }
  }

  Future<void> loadMorePosts() async {
    if (isLoadingPosts.value || !hasMorePosts.value) return;

    try {
      isLoadingPosts.value = true;

      final response = await _postRepository.getPosts(
        userId: userId.value,
        skip: userPosts.length,
        limit: 20,
      );

      if (response is List) {
        final newPosts =
            response
                .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
                .toList();

        userPosts.addAll(newPosts);
        hasMorePosts.value = newPosts.length >= 20;

        LoggerHelper.info('Loaded ${newPosts.length} more user posts');
      } else if (response is Map && response['posts'] != null) {
        final newPosts =
            (response['posts'] as List)
                .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
                .toList();

        userPosts.addAll(newPosts);
        hasMorePosts.value = newPosts.length >= 20;

        LoggerHelper.info('Loaded ${newPosts.length} more user posts');
      }
    } catch (e) {
      LoggerHelper.error('Error loading more posts', e);
    } finally {
      isLoadingPosts.value = false;
    }
  }

  void initializeWithUser(UserModel userModel) {
    user.value = userModel;
    userId.value = userModel.id;
    loadUserProfile();
  }

  void initializeWithUsername(String usernameParam) {
    username.value = usernameParam;
    loadUserProfileByUsername();
  }

  void clearData() {
    user.value = null;
    userId.value = '';
    username.value = '';
    userPosts.clear();
    isFollowing.value = false;
    followStatus.value = 'not_following';
    followersCount.value = 0;
    followingCount.value = 0;
    postsCount.value = 0;
    error.value = null;
    followError.value = null;
  }

  @override
  void onClose() {
    clearData();
    super.onClose();
  }
}
