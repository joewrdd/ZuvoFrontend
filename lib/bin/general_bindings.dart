import 'package:get/get.dart';
import '../utils/helpers/network_manager.dart';
import '../data/api/api_client.dart';
import '../data/services/interfaces/i_api_client.dart';
import '../data/services/http_service.dart';
import '../data/services/token_manager.dart';
import '../data/services/secure_storage_services.dart';
import '../data/services/interfaces/i_storage_service.dart';
import '../data/services/interfaces/i_avatar_repository.dart';
import '../data/services/interfaces/i_auth_repository.dart';
import '../data/services/interfaces/i_user_repository.dart';
import '../data/services/interfaces/i_post_repository.dart';
import '../data/services/interfaces/i_like_repository.dart';
import '../data/services/interfaces/i_follow_repository.dart';
import '../data/services/interfaces/i_bot_repository.dart';
import '../data/services/interfaces/i_notifications_repository.dart';
import '../data/services/interfaces/i_websocket_repository.dart';
import '../data/services/interfaces/i_payment_service.dart';
import '../data/api/repos/avatar_repo.dart';
import '../data/api/repos/auth_repo.dart';
import '../data/api/repos/user_repo.dart';
import '../data/api/repos/post_repo.dart';
import '../data/api/repos/like_repo.dart';
import '../data/api/repos/follow_repo.dart';
import '../data/api/repos/bot_repo.dart';
import '../data/api/repos/notifications_repo.dart';
import '../data/api/repos/websocket_repo.dart';
import '../data/services/payment_service.dart';
import '../ui/main/views/auth/controllers/auth_controller.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    // Network & Utilities
    Get.put(NetworkManager());

    // Storage Services
    Get.lazyPut<IStorageService>(() => SecureStorageService());

    // Core Services
    Get.lazyPut<HttpService>(() => HttpService());

    Get.lazyPut<TokenManager>(() => TokenManager(Get.find<IStorageService>()));

    Get.put<IApiClient>(
      ApiClient(
        httpService: Get.find<HttpService>(),
        tokenManager: Get.find<TokenManager>(),
      ),
      permanent: true,
    );

    // Repository Interfaces
    Get.put<IAvatarRepository>(
      AvatarRepository(Get.find<IApiClient>()),
      permanent: true,
    );

    Get.lazyPut<IAuthRepository>(() => AuthRepository(Get.find<IApiClient>()));

    Get.lazyPut<IUserRepository>(() => UserRepository(Get.find<IApiClient>()));

    Get.lazyPut<IPostRepository>(() => PostRepository(Get.find<IApiClient>()));

    Get.lazyPut<ILikeRepository>(() => LikeRepository(Get.find<IApiClient>()));

    Get.lazyPut<IFollowRepository>(
      () => FollowRepository(Get.find<IApiClient>()),
    );

    Get.lazyPut<IBotRepository>(() => BotRepository(Get.find<IApiClient>()));

    Get.lazyPut<INotificationsRepository>(
      () => NotificationsRepository(Get.find<IApiClient>()),
    );

    Get.lazyPut<IWebSocketRepository>(
      () => WebSocketRepository(Get.find<IApiClient>()),
    );

    Get.put<IPaymentService>(
      PaymentService(Get.find<IAvatarRepository>()),
      permanent: true,
    );

    // Controllers
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
  }
}
