import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class AddCaptionWidget extends StatelessWidget {
  const AddCaptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PostCreationController>();
    final isDark = HelperFunctions.isDarkMode(context);
    
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: controller.captionController,
            style: TextStyle(
              fontSize: 13,
              fontFamily: 'SFProDisplay',
              fontWeight: FontWeight.w400,
              letterSpacing: -0.5,
            ),
            cursorColor: ConstantColors.primary,
            cursorHeight: 16,
            maxLines: 4,
            maxLength: controller.maxCaptionLength,
            validator: controller.validateCaption,
            onChanged: controller.updateCaption,
            decoration: InputDecoration(
              hintText: 'Add a caption...',
              hintStyle: TextStyle(
                color:
                    isDark
                        ? ConstantColors.darkerGrey
                        : ConstantColors.darkerGrey.withValues(alpha: 0.55),
                fontSize: 13,
                fontFamily: 'SFProDisplay',
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              counterText: '',
              errorText: controller.captionError,
            ),
          ),
          if (controller.captionError != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                controller.captionError!,
                style: TextStyle(
                  color: ConstantColors.error,
                  fontSize: 11,
                  fontFamily: 'SFProDisplay',
                ),
              ),
            ),
        ],
      );
    });
  }
}
