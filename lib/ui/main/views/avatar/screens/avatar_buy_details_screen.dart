import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_buy_details_controller.dart';
import 'package:zuvo/ui/main/views/avatar/models/avatar_model.dart';
import 'package:zuvo/ui/main/views/avatar/screens/widgets/avatar_display_container.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';

class AvatarBuyDetailsScreen extends StatelessWidget {
  final AvatarModel avatar;

  const AvatarBuyDetailsScreen({super.key, required this.avatar});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AvatarBuyDetailsController(avatar));
    final isDark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      appBar: AppBar(
        backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
        elevation: 0,
        automaticallyImplyLeading: false,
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
            const SizedBox(width: 110),
            Text(
              'Avatar Details',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return _buildLoadingState();
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAvatarPreview(context, isDark),
              const SizedBox(height: ConstantSizes.lg),
              _buildAvatarInfo(context, isDark),
              const SizedBox(height: ConstantSizes.lg),
              _buildAvailabilityInfo(context, isDark),
              const SizedBox(height: ConstantSizes.lg),
              _buildPriceSection(context, isDark),
              const SizedBox(height: ConstantSizes.xl),
              _buildPurchaseButton(controller, context, isDark),
              const SizedBox(height: ConstantSizes.lg),
              _buildDescriptionSection(context, isDark),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircleDualDotsLoader(
        dotColor: ConstantColors.primary,
        size: 60,
        color: ConstantColors.primary,
        duration: 2000,
      ),
    );
  }

  Widget _buildAvatarPreview(BuildContext context, bool isDark) {
    final path = 'assets/${avatar.imageUrl.replaceFirst(RegExp(r'^/+'), '')}';
    final containerPath =
        'assets/${avatar.containerImageUrl.replaceFirst(RegExp(r'^/+'), '')}';

    return Center(
      child: Container(
        width: 250,
        height: 350,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(containerPath),
            fit: BoxFit.contain,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            if (avatar.avatarType != 'normal') ...[
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  margin: const EdgeInsets.only(top: 15, left: 15),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color:
                        isDark
                            ? ConstantColors.darkBlack
                            : ConstantColors.light,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    avatarTypeText(avatar.avatarType),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color:
                          isDark ? ConstantColors.white : ConstantColors.black,
                    ),
                  ),
                ),
              ),
            ],
            Expanded(
              child: Center(
                child: Image.asset(
                  path,
                  width: 220,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarInfo(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          avatar.name,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: isDark ? ConstantColors.white : ConstantColors.black,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: ConstantColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: ConstantColors.primary.withValues(alpha: 0.3),
            ),
          ),
          child: Text(
            _getTypeDisplayName(avatar.avatarType),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: ConstantColors.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAvailabilityInfo(BuildContext context, bool isDark) {
    final availabilityPercentage = (avatar.available / avatar.total) * 100;
    final isLowStock = availabilityPercentage <= 20;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            isDark
                ? ConstantColors.darkGrey.withValues(alpha: 0.3)
                : ConstantColors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              isLowStock
                  ? Colors.orange.withValues(alpha: 0.3)
                  : (isDark
                      ? ConstantColors.darkGrey
                      : ConstantColors.grey.withValues(alpha: 0.3)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isLowStock ? LucideIcons.triangle : LucideIcons.package,
                color:
                    isLowStock
                        ? Colors.orange
                        : (isDark
                            ? ConstantColors.white
                            : ConstantColors.black),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Availability',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDark ? ConstantColors.white : ConstantColors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${avatar.available} of ${avatar.total} remaining',
                style: TextStyle(
                  fontSize: 14,
                  color:
                      isDark
                          ? ConstantColors.white.withValues(alpha: 0.8)
                          : ConstantColors.black.withValues(alpha: 0.7),
                ),
              ),
              Text(
                '${availabilityPercentage.toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isLowStock ? Colors.orange : ConstantColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: availabilityPercentage / 100,
            backgroundColor:
                isDark
                    ? ConstantColors.darkGrey.withValues(alpha: 0.5)
                    : ConstantColors.grey.withValues(alpha: 0.3),
            valueColor: AlwaysStoppedAnimation<Color>(
              isLowStock ? Colors.orange : ConstantColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSection(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            ConstantColors.primary.withValues(alpha: 0.1),
            ConstantColors.primary.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: ConstantColors.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Price',
                style: TextStyle(
                  fontSize: 14,
                  color:
                      isDark
                          ? ConstantColors.white.withValues(alpha: 0.7)
                          : ConstantColors.black.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '\$${avatar.price.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: ConstantColors.primary,
                ),
              ),
            ],
          ),
          Icon(
            LucideIcons.dollarSign,
            size: 40,
            color: ConstantColors.primary.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }

  Widget _buildPurchaseButton(
    AvatarBuyDetailsController controller,
    BuildContext context,
    bool isDark,
  ) {
    final isAvailable = avatar.available > 0;
    final alreadyOwned = controller.alreadyOwned;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed:
            !isAvailable || alreadyOwned || controller.isPurchasing
                ? null
                : () => controller.startPurchase(),
        style: ElevatedButton.styleFrom(
          backgroundColor:
              alreadyOwned
                  ? Colors.green
                  : (isAvailable
                      ? ConstantColors.primary
                      : ConstantColors.grey),
          foregroundColor: ConstantColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: alreadyOwned ? 0 : (isAvailable ? 2 : 0),
        ),
        child:
            controller.isPurchasing
                ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircleDualDotsLoader(
                    dotColor: ConstantColors.primary,
                    size: 12,
                    color: ConstantColors.primary,
                    duration: 2000,
                  ),
                )
                : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      alreadyOwned
                          ? LucideIcons.check
                          : (isAvailable
                              ? LucideIcons.shoppingCart
                              : LucideIcons.x),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      alreadyOwned
                          ? 'Already Owned'
                          : (isAvailable
                              ? 'Buy Now - \$${avatar.price.toStringAsFixed(2)}'
                              : 'Sold Out'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
      ),
    );
  }

  Widget _buildDescriptionSection(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            isDark
                ? ConstantColors.darkGrey.withValues(alpha: 0.2)
                : ConstantColors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Avatar Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark ? ConstantColors.white : ConstantColors.black,
            ),
          ),
          const SizedBox(height: 12),
          _buildDetailRow(
            'Type',
            _getTypeDisplayName(avatar.avatarType),
            isDark,
          ),
          _buildDetailRow(
            'Created',
            avatar.createdAt.toString().split(' ')[0],
            isDark,
          ),
          _buildDetailRow(
            'Last Updated',
            avatar.updatedAt.toString().split(' ')[0],
            isDark,
          ),
          _buildDetailRow('Total Supply', '${avatar.total} avatars', isDark),
          _buildDetailRow('Remaining', '${avatar.available} avatars', isDark),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color:
                  isDark
                      ? ConstantColors.white.withValues(alpha: 0.7)
                      : ConstantColors.black.withValues(alpha: 0.6),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDark ? ConstantColors.white : ConstantColors.black,
            ),
          ),
        ],
      ),
    );
  }

  String _getTypeDisplayName(String type) {
    switch (type.toLowerCase()) {
      case 'limited':
        return 'Limited Edition';
      case 'hot':
        return 'Hot';
      case 'normal':
        return 'Normal';
      case 'almost_gone':
        return 'Almost Gone';
      default:
        return type.capitalize ?? type;
    }
  }
}
