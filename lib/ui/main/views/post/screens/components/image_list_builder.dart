import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/widgets/circle_dots_loader.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class ImageListBuilderWidget extends StatelessWidget {
  const ImageListBuilderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PostCreationController>();
    final isDark = HelperFunctions.isDarkMode(context);
    return Obx(() {
      return SizedBox(
        height: 250,
        width: double.infinity,
        child: ListView.builder(
          itemCount: controller.selectedAssets.length,
          shrinkWrap: true,
          physics: AlwaysScrollableScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final asset = controller.selectedAssets[index];
            return Container(
              height: 250,
              width: 250,
              margin: EdgeInsets.only(right: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(ConstantSizes.cardRadiusSm),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(ConstantSizes.cardRadiusSm),
                child: FutureBuilder<File?>(
                  future: asset.file,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done &&
                        snapshot.hasData &&
                        snapshot.data != null) {
                      return Image.file(
                        snapshot.data!,
                        fit: BoxFit.cover,
                        width: 250,
                        height: 250,
                      );
                    }
                    return Container(
                      color:
                          isDark
                              ? ConstantColors.darkGrey
                              : ConstantColors.grey,
                      child: Center(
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
            );
          },
        ),
      );
    });
  }
}
