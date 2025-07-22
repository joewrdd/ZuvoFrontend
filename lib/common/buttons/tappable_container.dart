import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class TappableContainerAnimated extends StatelessWidget {
  const TappableContainerAnimated({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TappableController(), tag: title);
    return GestureDetector(
      onTap: onTap,
      onTapDown: (_) => controller.onTapDown(),
      onTapUp: (_) => controller.onTapUp(),
      onTapCancel: () => controller.onTapCancel(),
      child: Obx(
        () => AnimatedScale(
          scale: controller.isPressed.value ? 0.98 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 400,
                height: 40,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(
                  horizontal: ConstantSizes.defaultSpace - 10,
                ),
                decoration: BoxDecoration(
                  color: ConstantColors.primary.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(
                    ConstantSizes.borderRadiusLg + 5,
                  ),
                ),
                child: Center(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: ConstantColors.textWhite,
                      fontFamily: 'SFProDisplay',
                      letterSpacing: -0.25,
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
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
