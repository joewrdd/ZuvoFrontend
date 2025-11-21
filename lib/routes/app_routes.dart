import 'package:get/get.dart';
import './routes.dart';
import '../ui/main/views/home/screens/home.dart';
import '../ui/main/views/auth/screens/login/login.dart';
import '../ui/main/views/auth/screens/register/register.dart';
import '../ui/main/views/auth/screens/forget_pass/forget_pass.dart';
import '../ui/main/views/auth/screens/verify_email/verify_email.dart';
import '../ui/main/views/auth/screens/create_username/create_username.dart';
import '../ui/main/views/auth/screens/create_pass/create_password.dart';
import '../ui/main/views/post/screens/post_info.dart';
import '../ui/main/views/post/screens/post.dart';
import '../ui/main/views/chat/screens/chat.dart';
import '../ui/main/views/notis/screens/inbox.dart';
import '../ui/main/views/search/screens/search.dart';
import '../ui/main/views/profile/screens/profile.dart';
import '../ui/main/views/settings/screens/settings.dart';
import '../ui/main/views/avatar/screens/style_avatar.dart';
import '../ui/main/views/search/screens/searched_profile.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: CustomRoutes.home, page: () => const HomeScreen()),
    GetPage(name: CustomRoutes.login, page: () => const LoginScreen()),
    GetPage(name: CustomRoutes.register, page: () => const RegisterScreen()),
    GetPage(
      name: CustomRoutes.forgetPass,
      page: () => const ForgetPassScreen(),
    ),
    GetPage(
      name: CustomRoutes.verifyEmail,
      page: () => const VerifyEmailScreen(),
    ),
    GetPage(
      name: CustomRoutes.createUsername,
      page: () => const CreateUsernameScreen(),
    ),
    GetPage(
      name: CustomRoutes.createPassword,
      page: () => const CreatePasswordScreen(),
    ),
    GetPage(name: CustomRoutes.post, page: () => const PostScreen()),
    GetPage(name: CustomRoutes.postInfo, page: () => PostInfoScreen()),
    GetPage(name: CustomRoutes.chat, page: () => const ChatScreen()),
    GetPage(name: CustomRoutes.inbox, page: () => const InboxScreen()),
    GetPage(name: CustomRoutes.search, page: () => const SearchScreen()),
    GetPage(name: CustomRoutes.profile, page: () => const ProfileScreen()),
    GetPage(
      name: CustomRoutes.searchedProfile,
      page: () => const SearchedProfileScreen(),
    ),
    GetPage(
      name: CustomRoutes.styleAvatar,
      page: () => const StyleAvatarScreen(),
    ),
    GetPage(name: CustomRoutes.settings, page: () => const SettingsScreen()),
  ];
}
