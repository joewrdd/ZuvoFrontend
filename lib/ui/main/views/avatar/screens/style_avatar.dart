import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_core_controller.dart';
import 'package:zuvo/ui/main/views/avatar/core/shop_avatar.dart';
import 'package:zuvo/ui/main/views/avatar/core/edit_avatar.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_edit_controller.dart';

class StyleAvatarScreen extends StatelessWidget {
  const StyleAvatarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    Get.put(AvatarCoreController());
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color:
                        isDark
                            ? ConstantColors.thirdly.withValues(alpha: 0.17)
                            : ConstantColors.fourthDark.withValues(alpha: 0.37),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.x300,
                    size: 24,
                    color: ConstantColors.textWhite,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              GetX<AvatarCoreController>(
                builder:
                    (controller) => Container(
                      width: 104,
                      height: 40,
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color:
                            isDark
                                ? ConstantColors.thirdly.withValues(alpha: 0.1)
                                : ConstantColors.fourthDark.withValues(
                                  alpha: 0.3,
                                ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Stack(
                        children: [
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOut,
                            left: controller.isShopMode ? 0 : 50,
                            top: 0,
                            child: Container(
                              width: 50,
                              height: 36,
                              decoration: BoxDecoration(
                                color:
                                    isDark
                                        ? ConstantColors.thirdly.withValues(
                                          alpha: 0.17,
                                        )
                                        : ConstantColors.fourthDark.withValues(
                                          alpha: 0.37,
                                        ),
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => controller.switchToShop(),
                                child: Container(
                                  width: 50,
                                  height: 40,
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Shop',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      fontFamily: 'SFProDisplay',
                                      color:
                                          isDark
                                              ? (controller.isShopMode
                                                  ? ConstantColors.textWhite
                                                  : Color.fromARGB(
                                                    255,
                                                    124,
                                                    143,
                                                    162,
                                                  ))
                                              : (controller.isShopMode
                                                  ? ConstantColors.white
                                                  : ConstantColors.white
                                                      .withValues(alpha: 0.55)),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () => controller.switchToEdit(),
                                child: Container(
                                  width: 50,
                                  height: 40,
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Edit',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      fontFamily: 'SFProDisplay',
                                      color:
                                          isDark
                                              ? (!controller.isShopMode
                                                  ? ConstantColors.textWhite
                                                  : Color.fromARGB(
                                                    255,
                                                    124,
                                                    143,
                                                    162,
                                                  ))
                                              : (!controller.isShopMode
                                                  ? ConstantColors.white
                                                  : ConstantColors.white
                                                      .withValues(alpha: 0.55)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
              ),
            ],
          ),
          actions: [
            GetX<AvatarCoreController>(
              builder:
                  (coreController) =>
                      !coreController.isShopMode
                          ? GetX<AvatarEditController>(
                            builder:
                                (editController) => Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: GestureDetector(
                                    onTap:
                                        editController.hasChanges &&
                                                !editController.isSaving
                                            ? () => _handleSave(editController)
                                            : null,
                                    child: Container(
                                      width: editController.isSaving ? 80 : 50,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color:
                                            editController.hasChanges
                                                ? ConstantColors.primary
                                                : ConstantColors.primary
                                                    .withValues(alpha: 0.5),
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      child: Center(
                                        child:
                                            editController.isSaving
                                                ? Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: const [
                                                    SizedBox(
                                                      width: 12,
                                                      height: 12,
                                                      child:
                                                          CircleDualDotsLoader(
                                                            dotColor:
                                                                ConstantColors
                                                                    .primary,
                                                            size: 12,
                                                            color:
                                                                ConstantColors
                                                                    .primary,
                                                            duration: 2000,
                                                          ),
                                                    ),
                                                    SizedBox(width: 6),
                                                    Text(
                                                      'Saving',
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            ConstantColors
                                                                .white,
                                                      ),
                                                    ),
                                                  ],
                                                )
                                                : Text(
                                                  'Save',
                                                  style: TextStyle(
                                                    fontSize: 12.9,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: 'SFProDisplay',
                                                    color: ConstantColors.white,
                                                    height: 0.8,
                                                  ),
                                                ),
                                      ),
                                    ),
                                  ),
                                ),
                          )
                          : const SizedBox.shrink(),
            ),
          ],
        ),
        backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
        body: GetX<AvatarCoreController>(
          builder:
              (controller) =>
                  controller.isShopMode
                      ? const ShopAvatar()
                      : const EditAvatar(),
        ),
      ),
    );
  }

  void _handleSave(AvatarEditController editController) async {
    final success = await editController.saveAvatarChanges();
    if (success) {}
  }
}
