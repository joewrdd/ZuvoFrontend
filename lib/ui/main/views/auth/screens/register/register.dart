import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/buttons/tappable_container.dart';
import 'package:zuvo/common/texts/custom_authform.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/ui/main/views/auth/screens/register/widgets/or_divider.dart';
import 'package:zuvo/ui/main/views/auth/screens/register/widgets/social_auth_buttons.dart';
import 'package:zuvo/ui/main/views/auth/screens/register/widgets/switch_login.dart';
import 'package:zuvo/ui/main/views/auth/screens/register/widgets/user_policy.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final authController = Get.find<AuthController>();
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      resizeToAvoidBottomInset: false,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.15),
          Image.asset(
            ConstantImages.msgIcon,
            width: 90,
            height: 90,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: ConstantSizes.spaceBtwItems),
          Text(
            'Hi new friend, I\'m Zuv',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? ConstantColors.light : ConstantColors.darkBlack,
              fontFamily: 'SFProDisplay',
              letterSpacing: -0.9,
              wordSpacing: 0.01,
            ),
          ),
          Text(
            'welcome to Zuvo',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? ConstantColors.light : ConstantColors.darkBlack,
              fontFamily: 'SFProDisplay',
              letterSpacing: -0.9,
              wordSpacing: 0.01,
            ),
          ),
          const SizedBox(height: ConstantSizes.spaceBtwItems + 5),
          Text(
            'Enter your email to get started',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color:
                  isDark
                      ? ConstantColors.fourthLight
                      : ConstantColors.fourthDark,
              fontFamily: 'SFProDisplay',
              letterSpacing: -0.9,
              wordSpacing: 0.01,
            ),
          ),
          const SizedBox(height: ConstantSizes.spaceBtwItems + 5),
          Padding(
            padding: const EdgeInsets.only(
              left: ConstantSizes.defaultSpace / 2,
              right: ConstantSizes.defaultSpace / 2,
            ),
            child: Form(
              key: authController.registerFormKey,
              child: CustomAuthFormField(
                title: 'Email',
                example: 'example@gmail.com',
                icon: HugeIcons.strokeRoundedUser03,
                iconColor:
                    isDark
                        ? ConstantColors.textWhite
                        : ConstantColors.darkBlack,
                iconSize: 16,
                controller: authController.emailController,
                validator: authController.validateEmail,
                errorText: authController.emailError,
              ),
            ),
          ),
          const SizedBox(height: ConstantSizes.spaceBtwInputFields + 5),
          Obx(
            () => Padding(
              padding: const EdgeInsets.only(left: 5.0, right: 5.0),
              child: TappableContainerAnimated(
                title: authController.isRegistering ? '' : 'Continue',
                onTap: authController.startEmailRegistration,
                icon: Icons.abc,
                isLoading: authController.isRegistering,
              ),
            ),
          ),
          const SizedBox(height: ConstantSizes.spaceBtwInputFields + 5),
          const UserPolicyWidget(),
          const SizedBox(height: ConstantSizes.spaceBtwSections * 1.5),
          const OrDividerWidget(),
          const SizedBox(height: ConstantSizes.spaceBtwSections * 1.5),
          const SocialAuthButtonsWidget(),
          SizedBox(height: MediaQuery.of(context).size.height * 0.12),

          const SwitchLoginWidget(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
