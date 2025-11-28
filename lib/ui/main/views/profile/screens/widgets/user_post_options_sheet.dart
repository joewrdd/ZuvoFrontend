import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/texts/custome_listtileprofile.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/ui/main/views/profile/controllers/profile_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class UserPostOptionsSheet extends StatefulWidget {
  final PostModel post;
  const UserPostOptionsSheet({super.key, required this.post});

  @override
  State<UserPostOptionsSheet> createState() => _UserPostOptionsSheetState();
}

class _UserPostOptionsSheetState extends State<UserPostOptionsSheet> {
  bool isDeleting = false;

  Future<void> _deletePost() async {
    setState(() => isDeleting = true);
    final controller = ProfileController.instance;
    final success = await controller.deletePost(widget.post.id);
    if (success) {
      Get.back();
      Get.back();
    } else {
      setState(() => isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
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
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: ConstantSizes.spaceBtwItems / 4,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 75,
                        height: 45,
                        decoration: BoxDecoration(
                          color: ConstantColors.dark.withValues(alpha: 0.86),
                          borderRadius: BorderRadius.circular(
                            ConstantSizes.borderRadiusLg,
                          ),
                        ),
                        child: Icon(LucideIcons.bookmark),
                      ),
                      SizedBox(width: ConstantSizes.spaceBtwItems),
                      Container(
                        width: 75,
                        height: 45,
                        decoration: BoxDecoration(
                          color: ConstantColors.dark.withValues(alpha: 0.86),
                          borderRadius: BorderRadius.circular(
                            ConstantSizes.borderRadiusLg,
                          ),
                        ),
                        child: Icon(LucideIcons.qrCode),
                      ),
                    ],
                  ),
                  SizedBox(height: ConstantSizes.spaceBtwItems),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.5),
                    child: Container(
                      width: double.infinity,
                      height: 289,
                      decoration: BoxDecoration(
                        color: ConstantColors.dark.withValues(alpha: 0.86),
                        borderRadius: BorderRadius.circular(
                          ConstantSizes.borderRadiusLg,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.5,
                          vertical: 12.5,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomeListTileProfile(
                              icon: LucideIcons.pen,
                              text: 'Edit',
                            ),
                            SizedBox(height: ConstantSizes.spaceBtwItems),
                            CustomeListTileProfile(
                              icon: LucideIcons.archive,
                              text: 'Archive',
                            ),
                            SizedBox(height: ConstantSizes.spaceBtwItems),
                            CustomeListTileProfile(
                              icon: LucideIcons.pin,
                              text: 'Pin to main grid',
                            ),
                            SizedBox(height: ConstantSizes.spaceBtwItems),
                            CustomeListTileProfile(
                              icon: LucideIcons.messageCircleOff,
                              text: 'Turn off commenting',
                            ),
                            SizedBox(height: ConstantSizes.spaceBtwItems),
                            CustomeListTileProfile(
                              icon: LucideIcons.eyeOff,
                              text: 'Hide like count on this post',
                            ),
                            SizedBox(height: ConstantSizes.spaceBtwItems),
                            CustomeListTileProfile(
                              icon: LucideIcons.share,
                              text: 'Hide share count on this post',
                            ),
                            SizedBox(height: ConstantSizes.spaceBtwItems),
                            GestureDetector(
                              onTap: isDeleting ? null : _deletePost,
                              child: Row(
                                children: [
                                  if (isDeleting) ...[
                                    CircleDualDotsLoader(
                                      dotColor: ConstantColors.error,
                                      size: 20,
                                      color: ConstantColors.error,
                                      duration: 1000,
                                    ),
                                    SizedBox(
                                      width: ConstantSizes.spaceBtwItems / 2,
                                    ),
                                  ] else ...[
                                    Icon(
                                      LucideIcons.trash,
                                      color: ConstantColors.error,
                                    ),
                                    SizedBox(
                                      width: ConstantSizes.spaceBtwItems,
                                    ),
                                  ],
                                  Text(
                                    isDeleting ? 'Deleting...' : 'Delete',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w400,
                                      color: ConstantColors.error,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
