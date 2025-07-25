import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/navigation/controller/nav_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              width: 0.5,
              color:
                  isDark
                      ? ConstantColors.fourthLight.withValues(alpha: 0.15)
                      : ConstantColors.fourthDark.withValues(alpha: 0.15),
            ),
          ),
          color: isDark ? ConstantColors.dark : ConstantColors.light,
        ),
        child: Obx(
          () => NavigationBarTheme(
            data: NavigationBarThemeData(
              indicatorColor: Colors.transparent,
              backgroundColor: Colors.transparent,
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              labelTextStyle: WidgetStateTextStyle.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'SFProDisplay',
                    fontSize: 10,
                    height: 0.5,
                  );
                }
                return TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                  fontFamily: 'SFProDisplay',
                  height: 0.5,
                );
              }),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 2, right: 2, top: 8),
              child: NavigationBar(
                height: 40,
                elevation: 0,
                selectedIndex: controller.selectedIndex.value,
                onDestinationSelected: (index) {
                  controller.selectedIndex.value = index;
                },
                destinations: [
                  NavigationDestination(
                    icon: Image.asset(
                      ConstantImages.homeIcon,
                      color: Colors.grey,
                      height: 21,
                      width: 21,
                    ),
                    label: 'Home',
                    selectedIcon: Image.asset(
                      ConstantImages.homeIcon,
                      height: 21,
                      width: 21,
                      color:
                          isDark ? ConstantColors.white : ConstantColors.black,
                    ),
                  ),
                  NavigationDestination(
                    icon: Image.asset(
                      ConstantImages.searchIcon,
                      color: Colors.grey,
                      height: 21,
                      width: 21,
                    ),
                    label: 'Search',
                    selectedIcon: Image.asset(
                      ConstantImages.searchIcon,
                      height: 21,
                      width: 21,
                      color:
                          isDark ? ConstantColors.white : ConstantColors.black,
                    ),
                  ),
                  NavigationDestination(
                    icon: Image.asset(
                      ConstantImages.postIcon,
                      color: Colors.grey,
                      height: 21,
                      width: 21,
                    ),
                    label: 'Post',
                    selectedIcon: Image.asset(
                      ConstantImages.postIcon,
                      height: 21,
                      width: 21,
                      color:
                          isDark ? ConstantColors.white : ConstantColors.black,
                    ),
                  ),
                  NavigationDestination(
                    icon: Image.asset(
                      ConstantImages.chatIcon,
                      color: Colors.grey,
                      height: 26,
                      width: 26,
                    ),
                    label: 'Chat',
                    selectedIcon: Image.asset(
                      ConstantImages.chatIcon,
                      height: 26,
                      width: 26,
                      color:
                          isDark ? ConstantColors.white : ConstantColors.black,
                    ),
                  ),
                  NavigationDestination(
                    icon: Image.asset(
                      ConstantImages.inbocIcon,
                      color: Colors.grey,
                      height: 22,
                      width: 22,
                    ),
                    label: 'Inbox',
                    selectedIcon: Image.asset(
                      ConstantImages.inbocIcon,
                      height: 22,
                      width: 22,
                      color:
                          isDark ? ConstantColors.white : ConstantColors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}
