import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:zuvo/data/services/interfaces/i_user_repository.dart';
import 'package:zuvo/data/services/interfaces/i_post_repository.dart';
import 'package:zuvo/ui/main/views/auth/models/user_model.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final IUserRepository _userRepository = Get.find<IUserRepository>();
  final IPostRepository _postRepository = Get.find<IPostRepository>();

  final Rx<UserModel?> user = Rx<UserModel?>(null);

  final RxInt followersCount = 0.obs;
  final RxInt followingCount = 0.obs;
  final RxInt postsCount = 0.obs;

  final RxList<PostModel> userPosts = <PostModel>[].obs;
  final RxBool isLoadingPosts = false.obs;
  final RxBool hasMorePosts = true.obs;

  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;

  final RxnString error = RxnString();

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  Future<void> loadUserProfile() async {
    try {
      isLoading.value = true;
      error.value = null;

      await Future.wait([
        _loadCurrentUserData(),
        _loadCurrentUserPosts(),
        _loadUserCounts(),
      ]);

      LoggerHelper.info('User profile loaded successfully');
    } catch (e) {
      error.value = 'Failed to load user profile';
      LoggerHelper.error('Error loading user profile', e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadCurrentUserData() async {
    try {
      final authController = Get.find<AuthController>();
      final currentUser = authController.currentUser;

      if (currentUser != null) {
        final response = await _userRepository.getUserById(currentUser.id);
        user.value = UserModel.fromJson(response);
      }
    } catch (e) {
      LoggerHelper.error('Error loading user data', e);
      rethrow;
    }
  }

  Future<void> _loadUserCounts() async {
    try {
      final authController = Get.find<AuthController>();
      final currentUser = authController.currentUser;

      if (currentUser != null) {
        final response = await _userRepository.getUserStats(currentUser.id);

        followersCount.value = response['followers_count'] ?? 0;
        followingCount.value = response['following_count'] ?? 0;
        postsCount.value = response['posts_count'] ?? 0;

        LoggerHelper.info(
          'User stats loaded: Posts: ${postsCount.value}, Followers: ${followersCount.value}, Following: ${followingCount.value}',
        );
      }
    } catch (e) {
      LoggerHelper.error('Error loading user counts', e);
    }
  }

  Future<void> _loadCurrentUserPosts() async {
    try {
      isLoadingPosts.value = true;

      final authController = Get.find<AuthController>();
      final currentUser = authController.currentUser;

      if (currentUser != null) {
        final response = await _postRepository.getPosts(
          userId: currentUser.id,
          skip: 0,
          limit: 20,
        );

        LoggerHelper.info('Posts response: $response');
        LoggerHelper.info('Response type: ${response.runtimeType}');

        if (response is List) {
          final postList =
              response
                  .map(
                    (json) => PostModel.fromJson(json as Map<String, dynamic>),
                  )
                  .toList();

          userPosts.value = postList;
          hasMorePosts.value = postList.length >= 20;

          LoggerHelper.info('Loaded ${postList.length} user posts');
        } else if (response is Map && response['posts'] != null) {
          final postList =
              (response['posts'] as List)
                  .map(
                    (json) => PostModel.fromJson(json as Map<String, dynamic>),
                  )
                  .toList();

          userPosts.value = postList;
          hasMorePosts.value = postList.length >= 20;

          LoggerHelper.info('Loaded ${postList.length} user posts');
        } else {
          LoggerHelper.info('No posts found in response');
        }
      }
    } catch (e) {
      LoggerHelper.error('Error loading user posts', e);
    } finally {
      isLoadingPosts.value = false;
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

  void editProfile() {
    LoggerHelper.info('Edit profile tapped');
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

      final authController = Get.find<AuthController>();
      final currentUser = authController.currentUser;

      if (currentUser != null) {
        final response = await _postRepository.getPosts(
          userId: currentUser.id,
          skip: userPosts.length,
          limit: 20,
        );

        if (response is List) {
          final newPosts =
              response
                  .map(
                    (json) => PostModel.fromJson(json as Map<String, dynamic>),
                  )
                  .toList();

          userPosts.addAll(newPosts);
          hasMorePosts.value = newPosts.length >= 20;

          LoggerHelper.info('Loaded ${newPosts.length} more user posts');
        } else if (response is Map && response['posts'] != null) {
          final newPosts =
              (response['posts'] as List)
                  .map(
                    (json) => PostModel.fromJson(json as Map<String, dynamic>),
                  )
                  .toList();

          userPosts.addAll(newPosts);
          hasMorePosts.value = newPosts.length >= 20;

          LoggerHelper.info('Loaded ${newPosts.length} more user posts');
        }
      }
    } catch (e) {
      LoggerHelper.error('Error loading more posts', e);
    } finally {
      isLoadingPosts.value = false;
    }
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toString();
    }
  }

  String get formattedFollowersCount => _formatNumber(followersCount.value);
  String get formattedFollowingCount => _formatNumber(followingCount.value);
  String get formattedPostsCount => _formatNumber(postsCount.value);

  void addNewPost(PostModel post) {
    userPosts.insert(0, post);
    postsCount.value = postsCount.value + 1;
    LoggerHelper.info('New post added to profile: ${post.id}');
  }

  Future<void> refreshAfterNewPost() async {
    try {
      await Future.wait([_loadCurrentUserPosts(), _loadUserCounts()]);
      LoggerHelper.info('Profile refreshed after new post');
    } catch (e) {
      LoggerHelper.error('Error refreshing after new post', e);
    }
  }

  Future<bool> deletePost(String postId) async {
    try {
      await _postRepository.deletePost(postId);
      userPosts.removeWhere((post) => post.id == postId);
      postsCount.value = postsCount.value - 1;
      LoggerHelper.info('Post deleted: $postId');
      return true;
    } catch (e) {
      LoggerHelper.error('Error deleting post', e);
      return false;
    }
  }

  void clearData() {
    user.value = null;
    userPosts.clear();
    followersCount.value = 0;
    followingCount.value = 0;
    postsCount.value = 0;
    error.value = null;
  }

  @override
  void onClose() {
    clearData();
    super.onClose();
  }
}
