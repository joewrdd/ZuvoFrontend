import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';

class TappableContainerAnimated extends StatelessWidget {
  const TappableContainerAnimated({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
    this.isLoading = false,
    this.loadingColor,
  });

  final String title;
  final IconData icon;
  final VoidCallback? onTap;
  final bool isLoading;
  final Color? loadingColor;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TappableController(), tag: title);
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      onTapDown: isLoading ? null : (_) => controller.onTapDown(),
      onTapUp: isLoading ? null : (_) => controller.onTapUp(),
      onTapCancel: isLoading ? null : () => controller.onTapCancel(),
      child: Obx(
        () => AnimatedScale(
          scale: controller.isPressed.value ? 0.98 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: Container(
            width: double.infinity,
            height: 42,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(
              horizontal: ConstantSizes.defaultSpace,
            ),
            decoration: BoxDecoration(
              color:
                  isLoading
                      ? ConstantColors.primary.withValues(alpha: 0.6)
                      : ConstantColors.primary.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(
                ConstantSizes.borderRadiusLg + 10,
              ),
            ),
            child: Center(
              child:
                  isLoading
                      ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircleDualDotsLoader(
                          dotColor: ConstantColors.primary,
                          size: 12,
                          color: ConstantColors.primary,
                          duration: 2000,
                        ),
                      )
                      : Text(
                        title,
                        style: TextStyle(
                          color: ConstantColors.textWhite,
                          fontFamily: 'SFProDisplay',
                          letterSpacing: -0.25,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
            ),
          ),
        ),
      ),
    );
  }
}

class TappableController extends GetxController {
  static TappableController get instance => Get.find();

  var isPressed = false.obs;

  void onTapDown() {
    isPressed.value = true;
  }

  void onTapUp() {
    isPressed.value = false;
  }

  void onTapCancel() {
    isPressed.value = false;
  }
}
