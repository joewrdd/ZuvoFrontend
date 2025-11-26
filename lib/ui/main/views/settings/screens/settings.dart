import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/settings/controllers/settings_controller.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(SettingsController());

    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? ConstantColors.thirdly.withValues(alpha: 0.17)
                          : ConstantColors.fourthDark.withValues(alpha: 0.37),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.moveLeft,
                  size: 15,
                  color: ConstantColors.textWhite,
                ),
              ),
            ),
            const SizedBox(width: ConstantSizes.spaceBtwItems),
            Text(
              'Settings',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontFamily: 'SFProDisplay',
                color: isDark ? ConstantColors.light : ConstantColors.dark,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(ConstantSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Section
            _buildSectionHeader('Account', isDark),
            const SizedBox(height: ConstantSizes.spaceBtwItems / 2),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedKey01,
              title: 'Change Password',
              subtitle: 'Update your password',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedShield01,
              title: 'Privacy',
              subtitle: 'Account privacy, blocked users',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedSecurity,
              title: 'Security',
              subtitle: 'Two-factor authentication',
              isDark: isDark,
              onTap: () {},
            ),

            const SizedBox(height: ConstantSizes.spaceBtwSections),

            // Preferences Section
            _buildSectionHeader('Preferences', isDark),
            const SizedBox(height: ConstantSizes.spaceBtwItems / 2),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedNotification02,
              title: 'Notifications',
              subtitle: 'Push notifications, email alerts',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedLanguageSkill,
              title: 'Language',
              subtitle: 'English (US)',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedMoon02,
              title: 'Theme',
              subtitle: 'Light, dark, or automatic',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedDataRecovery,
              title: 'Data Usage',
              subtitle: 'Cellular data settings',
              isDark: isDark,
              onTap: () {},
            ),

            const SizedBox(height: ConstantSizes.spaceBtwSections),

            // Support Section
            _buildSectionHeader('Support', isDark),
            const SizedBox(height: ConstantSizes.spaceBtwItems / 2),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedHelpCircle,
              title: 'Help Center',
              subtitle: 'Get help and support',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedMail01,
              title: 'Contact Us',
              subtitle: 'Send feedback or report issues',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedLicenseDraft,
              title: 'Terms & Privacy',
              subtitle: 'Legal information',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingItem(
              icon: HugeIcons.strokeRoundedInformationCircle,
              title: 'About',
              subtitle: 'App version, credits',
              isDark: isDark,
              onTap: () {},
            ),

            const SizedBox(height: ConstantSizes.spaceBtwSections * 2),

            // Logout Button
            Obx(
              () => Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: ConstantColors.error.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: ConstantColors.error.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    onTap:
                        controller.isLoggingOut.value
                            ? null
                            : () => controller.logout(),
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ConstantSizes.spaceBtwItems,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (controller.isLoggingOut.value) ...[
                            CircleDualDotsLoader(
                              dotColor: ConstantColors.error,
                              size: 20,
                              color: ConstantColors.error,
                              duration: 1000,
                            ),
                            const SizedBox(
                              width: ConstantSizes.spaceBtwItems / 2,
                            ),
                          ] else
                            Icon(
                              HugeIcons.strokeRoundedLogout01,
                              color: ConstantColors.error,
                              size: 20,
                            ),
                          if (!controller.isLoggingOut.value)
                            const SizedBox(
                              width: ConstantSizes.spaceBtwItems / 2,
                            ),
                          Text(
                            controller.isLoggingOut.value
                                ? 'Logging out...'
                                : 'Log Out',
                            style: TextStyle(
                              fontFamily: 'SFProDisplay',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: ConstantColors.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: ConstantSizes.spaceBtwSections),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        fontFamily: 'SFProDisplay',
        color: isDark ? ConstantColors.light : ConstantColors.dark,
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: ConstantSizes.spaceBtwItems / 2),
      decoration: BoxDecoration(
        color:
            isDark
                ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                : ConstantColors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(ConstantSizes.spaceBtwItems),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color:
                        isDark
                            ? ConstantColors.primary.withValues(alpha: 0.2)
                            : ConstantColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: ConstantColors.primary, size: 20),
                ),
                const SizedBox(width: ConstantSizes.spaceBtwItems),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SFProDisplay',
                          color:
                              isDark
                                  ? ConstantColors.light
                                  : ConstantColors.dark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'SFProDisplay',
                          color:
                              isDark
                                  ? ConstantColors.darkerGrey
                                  : ConstantColors.darkGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  LucideIcons.chevronRight,
                  color:
                      isDark
                          ? ConstantColors.darkerGrey
                          : ConstantColors.darkGrey,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
