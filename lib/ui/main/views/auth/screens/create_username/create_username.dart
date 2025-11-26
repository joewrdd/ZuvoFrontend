import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/buttons/tappable_container.dart';
import 'package:zuvo/common/texts/custom_textform.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';

class CreateUsernameScreen extends StatelessWidget {
  const CreateUsernameScreen({super.key});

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
                'Create your username',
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
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(
                left: ConstantSizes.defaultSpace / 2.5,
                right: ConstantSizes.defaultSpace / 2.5,
              ),
              child: Text(
                'Pick a name to use on Zuvo. Choose carefully, you can\'t change it later.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'SFProDisplay',
                  wordSpacing: -0.9,

                  color:
                      isDark
                          ? ConstantColors.textWhite.withValues(alpha: 0.7)
                          : ConstantColors.darkBlack.withValues(alpha: 0.7),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(
                left: ConstantSizes.defaultSpace / 2.5,
                right: ConstantSizes.defaultSpace / 2.5,
              ),
              child: Form(
                key: authController.createUsernameFormKey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      title: 'Username',
                      example: 'choose a unique name',
                      controller: authController.usernameController,
                      validator: authController.validateUsername,
                      onChanged:
                          (_) => authController.checkUsernameAvailability(),
                      textInputAction: TextInputAction.done,
                    ),
                    const SizedBox(height: 8),
                    Obx(
                      () =>
                          authController.isCheckingUsername
                              ? Row(
                                children: [
                                  SizedBox(
                                    width: 12,
                                    height: 12,
                                    child: CircleDualDotsLoader(
                                      dotColor: ConstantColors.primary,
                                      size: 12,
                                      color: ConstantColors.primary,
                                      duration: 2000,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Checking availability...',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontFamily: 'SFProDisplay',
                                      color:
                                          isDark
                                              ? ConstantColors.textWhite
                                                  .withValues(alpha: 0.7)
                                              : ConstantColors.darkBlack
                                                  .withValues(alpha: 0.7),
                                    ),
                                  ),
                                ],
                              )
                              : authController.isUsernameAvailable != null
                              ? Row(
                                children: [
                                  Icon(
                                    authController.isUsernameAvailable!
                                        ? Icons.check_circle
                                        : Icons.cancel,
                                    size: 12,
                                    color:
                                        authController.isUsernameAvailable!
                                            ? Colors.green
                                            : Colors.red,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    authController.isUsernameAvailable!
                                        ? 'Username is available'
                                        : 'Username is taken',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontFamily: 'SFProDisplay',
                                      color:
                                          authController.isUsernameAvailable!
                                              ? Colors.green
                                              : Colors.red,
                                    ),
                                  ),
                                ],
                              )
                              : const SizedBox.shrink(),
                    ),
                    Obx(
                      () =>
                          authController.usernameError != null
                              ? Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  authController.usernameError!,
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
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(
                left: ConstantSizes.defaultSpace / 1.5,
                right: ConstantSizes.defaultSpace / 1.5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Need inspiration? Check out these usernames: ',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'SFProDisplay',
                      wordSpacing: -0.9,

                      color:
                          isDark
                              ? ConstantColors.textWhite.withValues(alpha: 0.7)
                              : ConstantColors.darkBlack.withValues(alpha: 0.7),
                    ),
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwItems / 1.4),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...List.generate(3, (index) {
                        final usernames = [
                          'Mister-Dragon777',
                          'SuperLongUsernameExample123',
                          'ShortName',
                        ];
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom:
                                index != 2 ? ConstantSizes.spaceBtwItems : 0,
                          ),
                          child: IntrinsicWidth(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: ConstantSizes.defaultSpace / 2.8,
                                vertical: ConstantSizes.defaultSpace / 4.5,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    isDark
                                        ? ConstantColors.thirdly.withValues(
                                          alpha: 0.17,
                                        )
                                        : ConstantColors.thirdly.withValues(
                                          alpha: 0.17,
                                        ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                usernames[index],
                                maxLines: 1,
                                overflow: TextOverflow.visible,
                                style: TextStyle(
                                  letterSpacing: -0.25,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      isDark
                                          ? ConstantColors.textWhite
                                          : ConstantColors.darkBlack,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: ConstantSizes.spaceBtwSections),
                      Container(
                        width: 150,
                        padding: const EdgeInsets.symmetric(
                          horizontal: ConstantSizes.defaultSpace / 2.8,
                          vertical: ConstantSizes.defaultSpace / 4.5,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isDark
                                  ? ConstantColors.thirdly.withValues(
                                    alpha: 0.17,
                                  )
                                  : ConstantColors.thirdly.withValues(
                                    alpha: 0.17,
                                  ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              HugeIcons.strokeRoundedArrowReloadHorizontal,
                              color:
                                  isDark
                                      ? ConstantColors.textWhite
                                      : ConstantColors.darkBlack,
                              size: 16,
                            ),
                            const SizedBox(
                              width: ConstantSizes.spaceBtwItems / 2,
                            ),
                            Text(
                              'See more options',
                              maxLines: 1,
                              overflow: TextOverflow.visible,
                              style: TextStyle(
                                letterSpacing: -0.25,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color:
                                    isDark
                                        ? ConstantColors.textWhite
                                        : ConstantColors.darkBlack,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: ConstantSizes.spaceBtwSections * 7),
            Center(
              child: Obx(
                () => Padding(
                  padding: const EdgeInsets.only(left: 5.0, right: 5.0),
                  child: TappableContainerAnimated(
                    title: authController.isCheckingUsername ? '' : 'Continue',
                    onTap: authController.proceedToPasswordCreation,
                    icon: Icons.abc,
                    isLoading: authController.isCheckingUsername,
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
