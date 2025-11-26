import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/buttons/tappable_container.dart';
import 'package:zuvo/common/buttons/tappable_text.dart';
import 'package:zuvo/common/texts/custom_textform.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final authController = Get.find<AuthController>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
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
        actions: [
          TappableTextButton(
            text: 'Skip',
            onTap: () {},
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
      body: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight:
              MediaQuery.of(context).size.height -
              MediaQuery.of(context).padding.top -
              kToolbarHeight,
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              'Verify your email',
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
            const SizedBox(height: 20),
            Obx(
              () => Text(
                'Enter the 6 digit code sent to ${authController.signupEmail ?? "your email"}',
              ),
            ),
            Text(
              'Please check your email for the verification code.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                fontFamily: 'SFProDisplay',
                wordSpacing: -0.9,
                color:
                    isDark
                        ? ConstantColors.textWhite.withValues(alpha: 0.7)
                        : ConstantColors.darkBlack.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(
                left: ConstantSizes.defaultSpace / 2.5,
                right: ConstantSizes.defaultSpace / 2.5,
              ),
              child: Form(
                key: authController.verifyEmailFormKey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      title: 'Verification Code',
                      example: 'e.g. "A3NN1Z"',
                      controller: authController.verificationCodeController,
                      validator: authController.validateVerificationCode,
                      textInputAction: TextInputAction.done,
                    ),
                    Obx(
                      () =>
                          authController.verificationCodeError != null
                              ? Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  authController.verificationCodeError!,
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
            const SizedBox(height: ConstantSizes.spaceBtwSections * 14),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w300,
                  color:
                      isDark
                          ? ConstantColors.textWhite.withValues(alpha: 0.7)
                          : ConstantColors.darkBlack.withValues(alpha: 0.7),
                  fontFamily: 'SFProDisplay',
                  letterSpacing: -0.25,
                  wordSpacing: 0.01,
                ),
                children: [
                  TextSpan(
                    text: 'Didn\'t receive the code? ',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'SFProDisplay',
                      letterSpacing: -0.25,
                      color:
                          isDark
                              ? ConstantColors.textWhite.withValues(alpha: 0.7)
                              : ConstantColors.darkBlack.withValues(alpha: 0.7),
                    ),
                  ),
                  const TextSpan(text: ' '),
                  TextSpan(
                    text: 'Resend',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'SFProDisplay',
                      fontSize: 13,
                      color:
                          isDark
                              ? ConstantColors.textWhite
                              : ConstantColors.darkBlack,
                    ),
                    recognizer:
                        TapGestureRecognizer()
                          ..onTap = authController.resendVerificationCode,
                  ),
                ],
              ),
            ),
            const SizedBox(height: ConstantSizes.spaceBtwItems),
            Center(
              child: Obx(
                () => Padding(
                  padding: const EdgeInsets.only(left: 5.0, right: 5.0),
                  child: TappableContainerAnimated(
                    title: authController.isVerifyingEmail ? '' : 'Continue',
                    onTap: authController.verifyEmail,
                    icon: Icons.abc,
                    isLoading: authController.isVerifyingEmail,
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
