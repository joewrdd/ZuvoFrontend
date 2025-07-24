import 'package:get/get.dart';
import './routes.dart';
import '../ui/main/views/home/home.dart';
import '../ui/main/views/auth/screens/login/login.dart';
import '../ui/main/views/auth/screens/register/register.dart';
import '../ui/main/views/auth/screens/forget_pass/forget_pass.dart';
import '../ui/main/views/auth/screens/verify_email/verify_email.dart';
import '../ui/main/views/auth/screens/create_username/create_username.dart';
import '../ui/main/views/auth/screens/create_pass/create_password.dart';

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
  ];
}
