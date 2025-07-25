import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:get/get.dart';
import 'package:zuvo/common/shapes/circular_container.dart';
import 'package:zuvo/ui/main/views/drawer/controllers/drawer_controller.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/avatar_container.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final drawerController = Get.find<CustomDrawerController>();
    return AppBar(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      leadingWidth: 250,
      leading: Padding(
        padding: const EdgeInsets.only(left: 15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              ConstantImages.zuvoName,
              height: 140,
              width: 140,
              color: isDark ? ConstantColors.white : ConstantColors.black,
            ),
            const SizedBox(width: 10),
            Icon(
              HugeIcons.strokeRoundedArrowDown01,
              color: isDark ? ConstantColors.white : ConstantColors.black,
              size: 13,
            ),
          ],
        ),
      ),
      actions: [
        SizedBox(
          width: 50,
          height: 40,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                child: AvatarContainerWidget(
                  onTap: drawerController.handleMenuButtonPressed,
                ),
              ),
              Positioned(
                top: 27,
                right: 37,
                child: GestureDetector(
                  onTap: () {},
                  child: CustomCircularContainer(
                    backgroundColor: ConstantColors.success,
                    height: 10.5,
                    width: 10.5,
                    child: Icon(
                      Icons.create,
                      color: ConstantColors.textWhite,
                      size: 0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
