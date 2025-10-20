import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/container/search_container.dart';
import 'package:zuvo/common/buttons/tappable_text.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/ui/main/views/post/controllers/location_controller.dart';

class AddLocationMbs extends StatelessWidget {
  const AddLocationMbs({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(LocationController());

    return Container(
      height: MediaQuery.of(context).size.height * 0.88,
      width: double.infinity,
      decoration: BoxDecoration(
        color:
            isDark
                ? const Color.fromARGB(255, 25, 26, 28)
                : ConstantColors.light,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(ConstantSizes.borderRadiusLg),
          topRight: Radius.circular(ConstantSizes.borderRadiusLg),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: ConstantSizes.spaceBtwItems,
              right: ConstantSizes.spaceBtwItems,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  LucideIcons.mousePointer2,
                  size: 22,
                  color:
                      isDark
                          ? ConstantColors.fourthLight
                          : ConstantColors.fourthDark,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: ConstantSizes.spaceBtwItems / 1.5,
                  ),
                  child: Text(
                    'Locations',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                      height: 0.1,
                      color:
                          isDark
                              ? ConstantColors.fourthLight
                              : ConstantColors.fourthDark,
                    ),
                  ),
                ),
                TappableTextButton(
                  text: 'Cancel',
                  onTap: () {
                    Get.back();
                  },
                  fontSize: 14.5,
                  fontWeight: FontWeight.w500,
                  textColor: ConstantColors.primary,
                  fadedColor: ConstantColors.primary.withValues(alpha: 0.55),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
            child: CustomSearchContainer(
              text: "Search",
              showBorder: false,
              onChanged: (query) {
                controller.searchLocations(query);
              },
              isXIcon: true,
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(
                  child: CircleDualDotsLoader(
                    dotColor: ConstantColors.primary,
                    size: 30,
                    color: ConstantColors.primary,
                    duration: 2000,
                  ),
                );
              }

              final locations = controller.displayedLocations;

              if (locations.isEmpty) {
                String message;
                if (controller.isSearching.value) {
                  message =
                      'No locations found. Try searching for a specific place or address.';
                } else if (controller.currentPosition == null) {
                  message = 'Location access needed to show nearby places';
                } else if (!controller.hasApiKey) {
                  message = 'Location service unavailable';
                } else {
                  message = 'No nearby places found';
                }

                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        message,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontFamily: 'SFProDisplay',
                          fontWeight: FontWeight.w400,
                          color:
                              isDark
                                  ? ConstantColors.light.withValues(alpha: 0.55)
                                  : ConstantColors.dark.withValues(alpha: 0.55),
                        ),
                      ),
                      if (controller.currentPosition == null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: ElevatedButton(
                            onPressed:
                                () =>
                                    controller
                                        .getCurrentLocationAndNearbyPlaces(),
                            child: Text('Enable Location'),
                          ),
                        ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(
                  left: ConstantSizes.spaceBtwItems,
                  right: ConstantSizes.spaceBtwItems,
                ),
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  final location = locations[index];
                  return GestureDetector(
                    onTap: () {
                      // TODO: Handle Result Addition
                      Get.back(result: location);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            location.name,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontFamily: 'SFProDisplay',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  location.address,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontFamily: 'SFProDisplay',
                                    fontWeight: FontWeight.w400,
                                    color:
                                        isDark
                                            ? ConstantColors.light.withValues(
                                              alpha: 0.55,
                                            )
                                            : ConstantColors.dark.withValues(
                                              alpha: 0.55,
                                            ),
                                  ),
                                ),
                              ),
                              if (location.distance != null)
                                Text(
                                  controller.formatDistance(location.distance),
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontFamily: 'SFProDisplay',
                                    fontWeight: FontWeight.w400,
                                    color:
                                        isDark
                                            ? ConstantColors.light.withValues(
                                              alpha: 0.55,
                                            )
                                            : ConstantColors.dark.withValues(
                                              alpha: 0.55,
                                            ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: ConstantSizes.spaceBtwItems),
                        ],
                      ),
                    ),
                  );
                },
                itemCount: locations.length,
              );
            }),
          ),
        ],
      ),
    );
  }
}
