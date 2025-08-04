import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/search/controllers/search_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CustomSearchContainer extends StatelessWidget {
  const CustomSearchContainer({
    super.key,
    required this.text,
    this.icon = LucideIcons.search300,
    this.showBackground = true,
    this.showBorder = true,
    this.onTap,
    this.onChanged,
    this.autofocus = false,
    this.readOnly = false,
    this.controller,
    this.focusNode,
    this.padding = const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
    this.isXIcon = false,
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder, autofocus, readOnly;
  final VoidCallback? onTap;
  final Function(String)? onChanged;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry padding;
  final bool isXIcon;
  @override
  Widget build(BuildContext context) {
    final searchController = Get.put(CustomSearchController());
    final isDark = HelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: () {
        searchController.focusNode.requestFocus();
        onTap?.call();
      },
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 38,
                padding: EdgeInsets.all(ConstantSizes.sm - 3),
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
                          : ConstantColors.grey.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(
                    ConstantSizes.cardRadiusSm - 3,
                  ),
                  border:
                      showBorder
                          ? Border.all(color: ConstantColors.grey)
                          : null,
                ),
                child: Row(
                  children: [
                    Icon(
                      icon,
                      color:
                          isDark
                              ? ConstantColors.white.withValues(alpha: 0.4)
                              : ConstantColors.black.withValues(alpha: 0.4),
                      size: 20,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: TextField(
                        controller:
                            controller ?? searchController.textController,
                        focusNode: focusNode ?? searchController.focusNode,
                        readOnly: readOnly,
                        cursorHeight: 15,
                        autofocus: autofocus,
                        cursorColor:
                            isDark
                                ? ConstantColors.white.withValues(alpha: 0.4)
                                : ConstantColors.black.withValues(alpha: 0.4),
                        style: TextStyle(
                          color:
                              isDark
                                  ? ConstantColors.white.withValues(alpha: 0.4)
                                  : ConstantColors.black.withValues(alpha: 0.4),
                          fontWeight: FontWeight.w400,
                          fontFamily: "SFProDisplay",
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          hintText: text,
                          hintStyle: TextStyle(
                            fontFamily: "SFProDisplay",
                            color:
                                isDark
                                    ? ConstantColors.white.withValues(
                                      alpha: 0.4,
                                    )
                                    : ConstantColors.black.withValues(
                                      alpha: 0.4,
                                    ),
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                        onChanged: onChanged,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Obx(() {
              if (!searchController.isFocused.value) {
                return const SizedBox(width: 0);
              }
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                width:
                    isXIcon
                        ? (searchController.isFocused.value ? 30 : 0)
                        : (searchController.isFocused.value ? 55 : 0),
                child: Transform.translate(
                  offset: Offset(searchController.isFocused.value ? 0 : 20, 0),
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: searchController.isFocused.value ? 1 : 0,
                    child: Row(
                      children: [
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: searchController.handleCancel,
                          child:
                              isXIcon
                                  ? Container(
                                    height: 20,
                                    width: 20,
                                    decoration: BoxDecoration(
                                      color:
                                          isDark
                                              ? ConstantColors.darkerGrey
                                                  .withValues(alpha: 0.25)
                                              : ConstantColors.grey.withValues(
                                                alpha: 0.75,
                                              ),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: Icon(
                                      LucideIcons.x,
                                      size: 12,
                                      color:
                                          isDark
                                              ? ConstantColors.light
                                              : ConstantColors.dark,
                                    ),
                                  )
                                  : Text(
                                    'Cancel',
                                    style: TextStyle(
                                      fontFamily: "SFProDisplay",
                                      color:
                                          isDark
                                              ? ConstantColors.white.withValues(
                                                alpha: 0.4,
                                              )
                                              : ConstantColors.black.withValues(
                                                alpha: 0.4,
                                              ),
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
