import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zuvo/data/services/interfaces/i_auth_repository.dart';
import 'package:zuvo/data/services/token_manager.dart';
import 'package:zuvo/utils/local_storage/storage.dart';
import 'package:zuvo/utils/popups/loaders.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/routes/routes.dart';
import 'package:zuvo/ui/main/views/post/repositories/post_interaction_repository.dart';

//----- User-Specific Controllers to Delete on Logout -----
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/ui/navigation/controller/nav_controller.dart';
import 'package:zuvo/ui/main/views/home/controllers/home_feed_controller.dart';
import 'package:zuvo/ui/main/views/home/controllers/home_post_controller.dart';
import 'package:zuvo/ui/main/views/profile/controllers/profile_controller.dart';
import 'package:zuvo/ui/main/views/profile/controllers/edit_profile_controller.dart';
import 'package:zuvo/ui/main/views/search/controllers/search_controller.dart';
import 'package:zuvo/ui/main/views/search/controllers/searched_profile_controller.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_controller.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_info_controller.dart';
import 'package:zuvo/ui/main/views/post/controllers/location_controller.dart';
import 'package:zuvo/ui/main/views/comments/controllers/comment_controller.dart';
import 'package:zuvo/ui/main/views/comments/controllers/enhanced_comment_controller.dart';
import 'package:zuvo/ui/main/views/chat/controllers/chat_controller.dart';
import 'package:zuvo/ui/main/views/notis/controllers/inbox_controller.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_core_controller.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_shop_controller.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_edit_controller.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_buy_details_controller.dart';
import 'package:zuvo/ui/main/views/drawer/controllers/drawer_controller.dart';
import 'package:zuvo/common/controllers/liquid_pull_refresh.dart';

class SettingsController extends GetxController {
  static SettingsController get instance => Get.find();

  final IAuthRepository _authRepository = Get.find<IAuthRepository>();
  final TokenManager _tokenManager = Get.find<TokenManager>();

  final RxBool isLoggingOut = false.obs;

  //----- Logout -----
  Future<void> logout() async {
    try {
      isLoggingOut.value = true;

      //----- 1. Call Logout API (Optional - Can Fail) -----
      try {
        await _authRepository.logout();
      } catch (e) {
        LoggerHelper.error('Logout API failed', e);
      }

      //----- 2. Clear All Cached Data -----
      await _clearAllUserData();

      //----- 3. Navigate To Login -----
      Get.offAllNamed(CustomRoutes.login);

      Loaders.successSnackBar(
        title: 'Logged Out',
        message: 'You have been successfully logged out',
      );

      LoggerHelper.info('Logout completed successfully');
    } catch (e) {
      LoggerHelper.error('Error during logout', e);
      //----- Force Clear & Navigate Even On Error -----
      try {
        await _tokenManager.deleteTokens();
        await LocalStorage.instance().clearAll();
        await GetStorage().erase();
      } catch (_) {}
      Get.offAllNamed(CustomRoutes.login);
    } finally {
      isLoggingOut.value = false;
    }
  }

  //----- Clear All User Data -----
  Future<void> _clearAllUserData() async {
    //----- 1. Delete Auth Tokens -----
    await _tokenManager.deleteTokens();

    //----- 2. Clear LocalStorage -----
    await LocalStorage.instance().clearAll();

    //----- 3. Clear Default GetStorage Bucket -----
    await GetStorage().erase();

    //----- 4. Clear Image Cache -----
    await DefaultCacheManager().emptyCache();

    //----- 5. Reset Reactive Avatar Path to Default -----
    HelperFunctions.clearAvatarPath();

    //----- 6. Delete User Controllers that Hold User-Specific Data -----
    // (but NOT core services like IApiClient, TokenManager, repositories)
    _deleteUserControllers();

    LoggerHelper.info('All user data cleared');
  }

  //----- Delete User Controllers -----
  void _deleteUserControllers() {
    //----- FIRST: Clear Data from Controllers that are Registered -----
    //----- This Ensures Data is Cleared Even if Deletion Fails -----
    try {
      if (Get.isRegistered<HomeFeedController>()) {
        Get.find<HomeFeedController>().clearAllData();
      }
    } catch (_) {}

    try {
      if (Get.isRegistered<ProfileController>()) {
        Get.find<ProfileController>().clearData();
      }
    } catch (_) {}

    //----- Clear PostInteractionRepository Cache -----
    try {
      if (Get.isRegistered<PostInteractionRepository>()) {
        Get.find<PostInteractionRepository>().clearCache();
      }
    } catch (_) {}

    //----- Clear AuthController form data (it's permanent, not deleted) -----
    try {
      if (Get.isRegistered<AuthController>()) {
        Get.find<AuthController>().clearFormControllers();
      }
    } catch (_) {}

    //----- THEN: Delete All User-Specific Controllers (except AuthController) -----
    final controllers = <Function>[
      () => Get.delete<NavigationController>(force: true),
      () => Get.delete<HomeFeedController>(force: true),
      () => Get.delete<HomePostController>(force: true),
      () => Get.delete<ProfileController>(force: true),
      () => Get.delete<EditProfileController>(force: true),
      () => Get.delete<CustomSearchController>(force: true),
      () => Get.delete<SearchedProfileController>(force: true),
      () => Get.delete<PostController>(force: true),
      () => Get.delete<PostCreationController>(force: true),
      () => Get.delete<PostInfoController>(force: true),
      () => Get.delete<LocationController>(force: true),
      () => Get.delete<CommentController>(force: true),
      () => Get.delete<EnhancedCommentController>(force: true),
      () => Get.delete<ChatController>(force: true),
      () => Get.delete<InboxController>(force: true),
      () => Get.delete<AvatarCoreController>(force: true),
      () => Get.delete<AvatarShopController>(force: true),
      () => Get.delete<AvatarEditController>(force: true),
      () => Get.delete<AvatarBuyDetailsController>(force: true),
      () => Get.delete<CustomDrawerController>(force: true),
      () => Get.delete<LiquidPullRefreshController>(force: true),
    ];

    for (final deleteController in controllers) {
      try {
        deleteController();
      } catch (_) {}
    }

    LoggerHelper.info('All user controllers cleared and deleted');
  }
}
