import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:micro_loaders/micro_loaders.dart';
import 'package:zuvo/common/container/search_container.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';
import '../../../../../routes/routes.dart';
import '../controllers/search_controller.dart';
import '../widgets/search_user_card.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  // TODO: Actual Images
  final List<String> sampleImages = const [
    'https://images.unsplash.com/photo-1494790108755-2616c96ce29b?w=400',
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
    'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=400',
    'https://images.unsplash.com/photo-1544723795-3fb6469f5b39?w=400',
    'https://images.unsplash.com/photo-1547425260-76bcadfb4f2c?w=400',
    'https://images.unsplash.com/photo-1566492031773-4f4e44671d66?w=400',
    'https://images.unsplash.com/photo-1554151228-14d9def656e4?w=400',
    'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400',
    'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400',
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final searchController = Get.put(CustomSearchController());

    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
              child: CustomSearchContainer(
                text: "Search",
                showBorder: false,
                controller: searchController.textController,
                focusNode: searchController.focusNode,
                onChanged: (query) {},
              ),
            ),
            Expanded(
              child: Obx(() {
                if (searchController.shouldShowUserResults) {
                  return _buildUserSearchResults(searchController, isDark);
                }

                return _buildDefaultGridView(isDark);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserSearchResults(
    CustomSearchController searchController,
    bool isDark,
  ) {
    return Obx(() {
      if (searchController.isSearching.value) {
        return const Center(
          child: CircleDualDotsLoader(
            dotColor: ConstantColors.primary,
            size: 60,
            color: ConstantColors.primary,
            duration: 2000,
          ),
        );
      }

      if (searchController.searchError.value != null) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                HugeIcons.strokeRoundedRssError,
                color:
                    isDark
                        ? ConstantColors.darkerGrey
                        : ConstantColors.darkGrey,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                searchController.searchError.value!,
                style: TextStyle(
                  color: isDark ? ConstantColors.light : ConstantColors.dark,
                  fontSize: 14,
                  fontFamily: 'SFProDisplay',
                ),
              ),
            ],
          ),
        );
      }

      if (searchController.searchResults.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                HugeIcons.strokeRoundedUserSearch01,
                color:
                    isDark
                        ? ConstantColors.darkerGrey
                        : ConstantColors.darkGrey,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                'No users found',
                style: TextStyle(
                  color: isDark ? ConstantColors.light : ConstantColors.dark,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'SFProDisplay',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Try a different search term',
                style: TextStyle(
                  color:
                      isDark
                          ? ConstantColors.light.withValues(alpha: 0.7)
                          : ConstantColors.dark.withValues(alpha: 0.7),
                  fontSize: 14,
                  fontFamily: 'SFProDisplay',
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.only(top: 8),
        itemCount: searchController.searchResults.length,
        itemBuilder: (context, index) {
          final user = searchController.searchResults[index];
          return SearchUserCard(
            user: user,
            onTap: () {
              Get.toNamed(
                CustomRoutes.searchedProfile,
                parameters: {'userId': user.id},
              );
            },
          );
        },
      );
    });
  }

  Widget _buildDefaultGridView(bool isDark) {
    return CustomMaterialIndicator(
      onRefresh: () async {},
      backgroundColor: Colors.transparent,
      indicatorBuilder: (context, controller) {
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: CircleDualDotsLoader(
            dotColor: ConstantColors.primary,
            size: 120,
            color: ConstantColors.primary,
            duration: 2000,
          ),
        );
      },
      child: GridView.builder(
        padding: const EdgeInsets.all(0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 1,
          mainAxisSpacing: 1,
          childAspectRatio: 1,
        ),
        itemCount: 30,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                color:
                    isDark
                        ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
                        : ConstantColors.grey.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: Image.network(
                  sampleImages[index % sampleImages.length],
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color:
                          isDark
                              ? ConstantColors.darkerGrey.withValues(
                                alpha: 0.25,
                              )
                              : ConstantColors.grey.withValues(alpha: 0.75),
                      child: const Center(
                        child: CircleDotsLoader(
                          size: 20,
                          color: ConstantColors.primary,
                          duration: 1,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color:
                          isDark
                              ? ConstantColors.darkerGrey.withValues(
                                alpha: 0.25,
                              )
                              : ConstantColors.grey.withValues(alpha: 0.75),
                      child: Icon(
                        HugeIcons.strokeRoundedRssError,
                        color:
                            isDark
                                ? ConstantColors.darkerGrey
                                : ConstantColors.darkGrey,
                        size: 20,
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
