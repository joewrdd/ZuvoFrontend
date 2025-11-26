import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/buttons/tappable_container.dart';
import 'package:zuvo/common/buttons/tappable_text.dart';
import 'package:zuvo/common/texts/custom_authform.dart';
import 'package:zuvo/routes/routes.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/ui/main/views/auth/screens/login/widgets/or_divider.dart';
import 'package:zuvo/ui/main/views/auth/screens/login/widgets/remember_forget.dart';
import 'package:zuvo/ui/main/views/auth/screens/login/widgets/user_policy.dart';
import 'package:zuvo/ui/main/views/auth/screens/login/widgets/social_auth_buttons.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final authController = Get.find<AuthController>();
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      appBar: AppBar(
        title: Image.asset(ConstantImages.msgIcon, height: 40, width: 40),
        centerTitle: true,
        backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          TappableTextButton(
            text: 'Sign  Up',
            onTap: () => Get.toNamed(CustomRoutes.register),
            fontSize: 14,
            textColor:
                isDark ? ConstantColors.textWhite : ConstantColors.darkBlack,
            fadedColor:
                isDark
                    ? ConstantColors.textWhite.withValues(alpha: 0.75)
                    : ConstantColors.darkBlack.withValues(alpha: 0.75),
          ),
        ],
        actionsPadding: const EdgeInsets.only(right: 20, top: 5),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Text(
                'Login to your account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'SFProDisplay',
                  color:
                      isDark
                          ? ConstantColors.textWhite
                          : ConstantColors.darkBlack,
                ),
              ),
            ),
            const SizedBox(height: 20),
            UserPolicyWidget(),
            const SizedBox(height: 20),
            Form(
              key: authController.loginFormKey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: ConstantSizes.defaultSpace / 2,
                      right: ConstantSizes.defaultSpace / 2,
                    ),
                    child: CustomAuthFormField(
                      title: 'Email or Username',
                      example: 'e.g. "zuvo@gmail.com" or "zuvouser!"',
                      icon: HugeIcons.strokeRoundedUser03,
                      iconColor:
                          isDark
                              ? ConstantColors.textWhite
                              : ConstantColors.darkBlack,
                      iconSize: 16,
                      controller: authController.emailController,
                      validator: authController.validateEmail,
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                  const SizedBox(height: ConstantSizes.spaceBtwInputFields),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: ConstantSizes.defaultSpace / 2,
                      right: ConstantSizes.defaultSpace / 2,
                    ),
                    child: CustomAuthFormField(
                      title: 'Password',
                      example: '',
                      isPassword: true,
                      icon: HugeIcons.strokeRoundedLockPassword,
                      iconColor:
                          isDark
                              ? ConstantColors.textWhite
                              : ConstantColors.darkBlack,
                      iconSize: 16,
                      controller: authController.passwordController,
                      validator: authController.validatePassword,
                      textInputAction: TextInputAction.done,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Obx(
                    () =>
                        authController.emailError != null ||
                                authController.passwordError != null
                            ? Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: ConstantSizes.defaultSpace / 2,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (authController.emailError != null)
                                    Text(
                                      authController.emailError!,
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 12,
                                        fontFamily: 'SFProDisplay',
                                      ),
                                    ),
                                  if (authController.passwordError != null)
                                    Text(
                                      authController.passwordError!,
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 12,
                                        fontFamily: 'SFProDisplay',
                                      ),
                                    ),
                                ],
                              ),
                            )
                            : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: ConstantSizes.spaceBtwItems / 1.8),
            const RememberForgetWidget(),
            const SizedBox(height: ConstantSizes.defaultSpace * 1.5),
            OrDividerWidget(),
            const SizedBox(height: ConstantSizes.defaultSpace * 1.5),
            SocialAuthButtonsWidget(),
            const SizedBox(height: ConstantSizes.spaceBtwSections * 7),
            Obx(
              () => Padding(
                padding: const EdgeInsets.only(left: 5.0, right: 5.0),
                child: TappableContainerAnimated(
                  title: authController.isLoggingIn ? '' : 'Continue',
                  onTap: authController.login,
                  icon: Icons.abc,
                  isLoading: authController.isLoggingIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
