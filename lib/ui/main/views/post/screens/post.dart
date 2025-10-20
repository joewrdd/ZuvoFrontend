import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/current_image_view.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/gallery_images.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/header_post.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/multi_switch_row.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/tab_container_switch.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PostCreationController());
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: SafeArea(
        child: Column(
          children: [
            PostHeader(),
            CurrentImageViewWidget(controller: controller),
            MultiSwitchRowWidget(controller: controller),
            GalleryImagesWidget(controller: controller),
            TabContainerSwitchWidget(),
          ],
        ),
      ),
    );
  }
}
