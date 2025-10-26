import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/post/controllers/location_controller.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';
import 'package:zuvo/ui/main/views/post/screens/components/add_location_mbs.dart';
import 'package:zuvo/ui/main/views/post/screens/components/list_tile_post_info.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class AddLocationComponent extends StatelessWidget {
  const AddLocationComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final postCreationController = Get.find<PostCreationController>();
    final locationController = Get.put(LocationController());
    final isDark = HelperFunctions.isDarkMode(context);

    return Obx(() {
      return Column(
        children: [
          ListTilePostInfo(
            title:
                postCreationController.selectedLocation != null
                    ? postCreationController.selectedLocation!.name
                    : 'Add location',
            subtitle: postCreationController.selectedLocation?.address,
            icon: HugeIcons.strokeRoundedLocation04,
            trailingIcon: LucideIcons.chevronRight,
            onTap: () async {
              final result = await showModalBottomSheet<dynamic>(
                backgroundColor:
                    isDark
                        ? const Color.fromARGB(255, 25, 26, 28)
                        : ConstantColors.light,
                isScrollControlled: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                context: context,
                builder: (context) => AddLocationMbs(),
              );

              if (result != null) {
                postCreationController.setLocation(result);
              }
            },
          ),

          if (locationController.nearbyLocations.isNotEmpty)
            SizedBox(
              height: 30,
              width: double.infinity,
              child: ListView.separated(
                shrinkWrap: true,
                physics: AlwaysScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  final location = locationController.nearbyLocations[index];
                  return IntrinsicWidth(
                    child: GestureDetector(
                      onTap: () {
                        postCreationController.setLocation(location);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: ConstantSizes.defaultSpace / 4,
                          vertical: ConstantSizes.defaultSpace / 3.5,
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
                          borderRadius: BorderRadius.circular(
                            ConstantSizes.iconXs - 8,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            location.name,
                            maxLines: 1,
                            overflow: TextOverflow.visible,
                            style: TextStyle(
                              letterSpacing: -0.25,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'SFProDisplay',
                              color:
                                  isDark
                                      ? ConstantColors.textWhite
                                      : ConstantColors.darkBlack,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder:
                    (context, index) =>
                        SizedBox(width: ConstantSizes.spaceBtwItemsSmall / 2),
                itemCount: locationController.nearbyLocations.length,
              ),
            ),
        ],
      );
    });
  }
}
