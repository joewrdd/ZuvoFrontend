import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/micro_loaders.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_controller.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/future_widgets.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CurrentImageViewWidget extends StatelessWidget {
  const CurrentImageViewWidget({super.key, required this.controller});

  final PostController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Expanded(
      flex: 3,
      child: Container(
        width: double.infinity,
        color: isDark ? Colors.black : Colors.white,
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircleDotsLoader(
                size: 20,
                color: ConstantColors.primary,
                duration: 1,
              ),
            );
          }

          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.fileWarning300,
                    color: ConstantColors.error,
                    size: 24,
                  ),
                  SizedBox(height: 16),
                  Text(
                    controller.errorMessage.value,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => controller.loadGallery(),
                    child: Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (controller.selectedAsset.value == null) {
            return Center(
              child: Text(
                'No image selected',
                style: TextStyle(
                  color: isDark ? Colors.white70 : Colors.black54,
                  fontSize: 16,
                  fontFamily: 'SFProDisplay',
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.5,
                ),
              ),
            );
          }

          return FutureBuilder<Widget>(
            future: buildImageWidget(controller.selectedAsset.value!, context),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircleDotsLoader(
                    size: 20,
                    color: ConstantColors.primary,
                    duration: 1,
                  ),
                );
              }
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Error loading image',
                    style: TextStyle(
                      color: ConstantColors.error,
                      fontSize: 16,
                      fontFamily: 'SFProDisplay',
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.5,
                    ),
                  ),
                );
              }
              if (snapshot.hasData) {
                return snapshot.data!;
              }
              return Container(color: Colors.grey);
            },
          );
        }),
      ),
    );
  }
}
