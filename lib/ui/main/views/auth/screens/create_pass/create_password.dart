import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/buttons/tappable_container.dart';
import 'package:zuvo/common/texts/custom_authform.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CreatePasswordScreen extends StatelessWidget {
  const CreatePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final authController = Get.find<AuthController>();
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Image.asset(ConstantImages.msgIcon, height: 40, width: 40),
        centerTitle: true,
        backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            HugeIcons.strokeRoundedArrowLeft01,
            color: isDark ? ConstantColors.textWhite : ConstantColors.darkBlack,
          ),
        ),
      ),
      body: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight:
              MediaQuery.of(context).size.height -
              MediaQuery.of(context).padding.top -
              kToolbarHeight,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Center(
              child: Text(
                'Set a password',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'SFProDisplay',
                  color:
                      isDark
                          ? ConstantColors.textWhite
                          : ConstantColors.darkBlack,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.only(
                left: ConstantSizes.defaultSpace / 2.5,
                right: ConstantSizes.defaultSpace / 2.5,
              ),
              child: Form(
                key: authController.createPasswordFormKey,
                child: Column(
                  children: [
                    CustomAuthFormField(
                      title: 'Password',
                      example: 'Password must be at least 8 characters long',
                      isPassword: true,
                      icon: HugeIcons.strokeRoundedPasswordValidation,
                      iconColor:
                          isDark
                              ? ConstantColors.textWhite
                              : ConstantColors.darkBlack,
                      iconSize: 16,
                      controller: authController.passwordController,
                      validator: authController.validatePassword,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: ConstantSizes.spaceBtwInputFields),
                    CustomAuthFormField(
                      title: 'Confirm Password',
                      example: 'Re-enter your password',
                      isPassword: true,
                      icon: HugeIcons.strokeRoundedPasswordValidation,
                      iconColor:
                          isDark
                              ? ConstantColors.textWhite
                              : ConstantColors.darkBlack,
                      iconSize: 16,
                      controller: authController.confirmPasswordController,
                      validator: authController.validateConfirmPassword,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: ConstantSizes.spaceBtwInputFields),
                    CustomAuthFormField(
                      title: 'First Name',
                      example: 'Enter your first name',
                      icon: HugeIcons.strokeRoundedUser03,
                      iconColor:
                          isDark
                              ? ConstantColors.textWhite
                              : ConstantColors.darkBlack,
                      iconSize: 16,
                      controller: authController.firstNameController,
                      validator: authController.validateName,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: ConstantSizes.spaceBtwInputFields),
                    CustomAuthFormField(
                      title: 'Last Name',
                      example: 'Enter your last name',
                      icon: HugeIcons.strokeRoundedUser03,
                      iconColor:
                          isDark
                              ? ConstantColors.textWhite
                              : ConstantColors.darkBlack,
                      iconSize: 16,
                      controller: authController.lastNameController,
                      validator: authController.validateName,
                      textInputAction: TextInputAction.done,
                    ),
                    Obx(
                      () =>
                          authController.passwordError != null
                              ? Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  authController.passwordError!,
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                    fontFamily: 'SFProDisplay',
                                  ),
                                ),
                              )
                              : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: ConstantSizes.spaceBtwSections * 10),
            Center(
              child: Obx(
                () => Padding(
                  padding: const EdgeInsets.only(left: 5.0, right: 5.0),
                  child: TappableContainerAnimated(
                    title: authController.isRegistering ? '' : 'Join Zuvo',
                    onTap: authController.completeRegistration,
                    icon: Icons.abc,
                    isLoading: authController.isRegistering,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
