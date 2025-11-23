import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../../controllers/profile_controller.dart';
import '../../controllers/edit_profile_controller.dart';

class EditProfileSheet extends StatelessWidget {
  const EditProfileSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(EditProfileController());
    final profileController = ProfileController.instance;

    return Container(
      decoration: BoxDecoration(
        color:
            isDark
                ? const Color.fromARGB(255, 25, 26, 28)
                : ConstantColors.light,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color:
                  isDark
                      ? ConstantColors.darkerGrey.withValues(alpha: 0.5)
                      : ConstantColors.grey.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(ConstantSizes.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: ConstantColors.darkerGrey,
                    ),
                  ),
                ),
                Text(
                  'Edit Profile',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark ? ConstantColors.light : ConstantColors.dark,
                  ),
                ),
                Obx(() {
                  final isSaving = controller.isSaving.value;
                  return GestureDetector(
                    onTap: isSaving ? null : () => controller.saveProfile(),
                    child:
                        isSaving
                            ? SizedBox(
                              width: 20,
                              height: 20,
                              child: Center(
                                child: Padding(
                                  padding: EdgeInsets.all(6.0),
                                  child: CircleDualDotsLoader(
                                    dotColor: ConstantColors.primary,
                                    size: 20,
                                    color: ConstantColors.primary,
                                    duration: 2000,
                                  ),
                                ),
                              ),
                            )
                            : Text(
                              'Done',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: ConstantColors.primary,
                              ),
                            ),
                  );
                }),
              ],
            ),
          ),

          Divider(
            height: 1,
            thickness: 0.5,
            color:
                isDark
                    ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                    : ConstantColors.grey.withValues(alpha: 0.3),
          ),

          // Form Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(ConstantSizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Picture Section
                  Center(
                    child: Obx(() {
                      final isUploading = controller.isUploadingImage.value;
                      final rawImageUrl =
                          controller.profilePictureUrl.value ??
                          profileController.user.value?.profilePictureUrl;
                      final imageUrl = HelperFunctions.getValidImageUrl(rawImageUrl);

                      return GestureDetector(
                        onTap:
                            isUploading
                                ? null
                                : () =>
                                    controller.pickAndUploadProfilePicture(),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 90,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ConstantColors.darkerGrey.withValues(
                                      alpha: 0.3,
                                    ),
                                    image:
                                        imageUrl != null
                                            ? () {
                                              final validUrl = HelperFunctions.getValidImageUrl(imageUrl);
                                              return validUrl != null
                                                  ? DecorationImage(
                                                    image: NetworkImage(validUrl),
                                                    fit: BoxFit.cover,
                                                  )
                                                  : null;
                                            }()
                                            : null,
                                  ),
                                  child:
                                      isUploading
                                          ? Center(
                                            child: Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: CircleDualDotsLoader(
                                                dotColor:
                                                    ConstantColors.primary,
                                                size: 12.5,
                                                color: ConstantColors.primary,
                                                duration: 2000,
                                              ),
                                            ),
                                          )
                                          : imageUrl == null
                                          ? Icon(
                                            LucideIcons.user,
                                            size: 40,
                                            color: ConstantColors.darkerGrey,
                                          )
                                          : null,
                                ),
                                if (!isUploading)
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: ConstantColors.primary,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color:
                                              isDark
                                                  ? const Color.fromARGB(
                                                    255,
                                                    25,
                                                    26,
                                                    28,
                                                  )
                                                  : ConstantColors.light,
                                          width: 2,
                                        ),
                                      ),
                                      child: Icon(
                                        LucideIcons.camera,
                                        size: 16,
                                        color: ConstantColors.textWhite,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              isUploading ? 'Uploading...' : 'Change Photo',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color:
                                    isUploading
                                        ? ConstantColors.darkerGrey
                                        : ConstantColors.primary,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwSections),

                  // Username
                  _buildLabel('Username', isDark),
                  _buildTextField(
                    textController: controller.usernameController,
                    hint: 'Enter username',
                    isDark: isDark,
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwItems),

                  // Email
                  _buildLabel('Email', isDark),
                  _buildTextField(
                    textController: controller.emailController,
                    hint: 'Enter email',
                    isDark: isDark,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwItems),

                  // First Name
                  _buildLabel('First Name', isDark),
                  _buildTextField(
                    textController: controller.firstNameController,
                    hint: 'Enter first name',
                    isDark: isDark,
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwItems),

                  // Last Name
                  _buildLabel('Last Name', isDark),
                  _buildTextField(
                    textController: controller.lastNameController,
                    hint: 'Enter last name',
                    isDark: isDark,
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwItems),

                  // Bio
                  _buildLabel('Bio', isDark),
                  _buildTextField(
                    textController: controller.bioController,
                    hint: 'Tell us about yourself',
                    isDark: isDark,
                    maxLines: 4,
                    maxLength: 500,
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwItems),

                  // Date of Birth
                  _buildLabel('Date of Birth', isDark),
                  Obx(() {
                    return GestureDetector(
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate:
                              controller.selectedDateOfBirth.value ??
                              DateTime.now().subtract(Duration(days: 365 * 18)),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                          builder: (context, child) {
                            return Theme(
                              data: Theme.of(context).copyWith(
                                colorScheme: ColorScheme.light(
                                  primary: ConstantColors.primary,
                                ),
                              ),
                              child: child!,
                            );
                          },
                        );
                        controller.updateDateOfBirth(date);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: ConstantSizes.md,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isDark
                                  ? ConstantColors.darkerGrey.withValues(
                                    alpha: 0.3,
                                  )
                                  : ConstantColors.grey.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color:
                                isDark
                                    ? ConstantColors.darkerGrey.withValues(
                                      alpha: 0.5,
                                    )
                                    : ConstantColors.grey.withValues(
                                      alpha: 0.5,
                                    ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              controller.selectedDateOfBirth.value != null
                                  ? HelperFunctions.getFormattedDate(
                                    controller.selectedDateOfBirth.value!,
                                  )
                                  : 'Select date',
                              style: TextStyle(
                                fontSize: 13,
                                color:
                                    controller.selectedDateOfBirth.value != null
                                        ? (isDark
                                            ? ConstantColors.light
                                            : ConstantColors.dark)
                                        : ConstantColors.darkerGrey,
                              ),
                            ),
                            Icon(
                              LucideIcons.calendar,
                              size: 18,
                              color: ConstantColors.darkerGrey,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: ConstantSizes.spaceBtwItems),

                  // Location
                  _buildLabel('Location', isDark),
                  _buildTextField(
                    textController: controller.locationController,
                    hint: 'Enter location',
                    isDark: isDark,
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwItems),

                  // Website
                  _buildLabel('Website', isDark),
                  _buildTextField(
                    textController: controller.websiteController,
                    hint: 'Enter website URL',
                    isDark: isDark,
                    keyboardType: TextInputType.url,
                  ),

                  const SizedBox(height: ConstantSizes.spaceBtwSections),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isDark ? ConstantColors.light : ConstantColors.dark,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController textController,
    required String hint,
    required bool isDark,
    int maxLines = 1,
    int? maxLength,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: textController,
      maxLines: maxLines,
      maxLength: maxLength,
      cursorColor: ConstantColors.primary,
      cursorHeight: 13,
      keyboardType: keyboardType,
      style: TextStyle(
        fontSize: 13,
        color: isDark ? ConstantColors.light : ConstantColors.dark,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: ConstantColors.darkerGrey, fontSize: 13),
        filled: true,
        fillColor:
            isDark
                ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                : ConstantColors.grey.withValues(alpha: 0.2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color:
                isDark
                    ? ConstantColors.darkerGrey.withValues(alpha: 0.5)
                    : ConstantColors.grey.withValues(alpha: 0.5),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color:
                isDark
                    ? ConstantColors.darkerGrey.withValues(alpha: 0.5)
                    : ConstantColors.grey.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: ConstantColors.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ConstantSizes.md,
          vertical: 14,
        ),
        counterStyle: TextStyle(fontSize: 11, color: ConstantColors.darkerGrey),
      ),
    );
  }
}
