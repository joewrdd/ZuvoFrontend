import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';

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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 415,
                height: 42,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(
                  horizontal: ConstantSizes.defaultSpace,
                ),
                decoration: BoxDecoration(
                  color: isLoading 
                      ? ConstantColors.primary.withValues(alpha: 0.6)
                      : ConstantColors.primary.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(
                    ConstantSizes.borderRadiusLg + 10,
                  ),
                ),
                child: Center(
                  child: isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              loadingColor ?? ConstantColors.textWhite,
                            ),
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
            ],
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
