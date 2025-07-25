import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/buttons/tappable_container.dart';
import 'package:zuvo/common/texts/custom_authform.dart';
import 'package:zuvo/ui/navigation/nav.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CreatePasswordScreen extends StatelessWidget {
  const CreatePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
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
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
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
                child: CustomAuthFormField(
                  title: 'Password',
                  example: 'Password must be at least 8 characters long',
                  isPassword: true,
                  icon: HugeIcons.strokeRoundedPasswordValidation,
                  iconColor: ConstantColors.textWhite,
                  iconSize: 16,
                ),
              ),
              const SizedBox(height: ConstantSizes.spaceBtwSections * 18),
              Center(
                child: TappableContainerAnimated(
                  title: 'Continue',
                  onTap: () => Get.to(NavigationMenu()),
                  icon: Icons.abc,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
