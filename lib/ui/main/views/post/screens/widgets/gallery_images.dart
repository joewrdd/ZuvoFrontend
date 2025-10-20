import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/micro_loaders.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/future_widgets.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';

class GalleryImagesWidget extends StatelessWidget {
  const GalleryImagesWidget({super.key, required this.controller});

  final PostCreationController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Expanded(
      flex: 2,
      child: Obx(() {
        if (controller.isLoadingGallery) {
          return const Center(
            child: CircleDotsLoader(
              size: 20,
              color: ConstantColors.primary,
              duration: 1,
            ),
          );
        }

        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
            childAspectRatio: 1,
          ),
          itemCount: controller.galleryAssets.length,
          itemBuilder: (context, index) {
            final asset = controller.galleryAssets[index];
            return GestureDetector(
              onTap: () => controller.selectAsset(asset),
              child: Obx(() {
                final isSelected = controller.isAssetSelected(asset);
                final selectionIndex = controller.getAssetSelectionIndex(asset);

                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border:
                            isSelected
                                ? Border.all(
                                  color: ConstantColors.primary,
                                  width:
                                      controller.isMultiSelectMode
                                          ? 3
                                          : 2,
                                )
                                : null,
                      ),
                      child: FutureBuilder<Widget>(
                        future: buildThumbnailWidget(asset, context),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            return snapshot.data!;
                          }
                          return Container(
                            color:
                                isDark
                                    ? ConstantColors.darkerGrey.withValues(
                                      alpha: 0.25,
                                    )
                                    : ConstantColors.grey.withValues(
                                      alpha: 0.75,
                                    ),
                            child: const Center(
                              child: CircleDotsLoader(
                                size: 20,
                                color: ConstantColors.primary,
                                duration: 1,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    if (controller.isMultiSelectMode)
                      Positioned(
                        top: 8,
                        right: 6,
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? ConstantColors.primary
                                    : Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:
                                  isSelected
                                      ? ConstantColors.primary
                                      : Colors.grey,
                              width: 2,
                            ),
                          ),
                          child:
                              isSelected
                                  ? Center(
                                    child: Text(
                                      '$selectionIndex',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )
                                  : null,
                        ),
                      ),
                  ],
                );
              }),
            );
          },
        );
      }),
    );
  }
}
