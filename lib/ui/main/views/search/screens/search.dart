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
    'https://images.unsplash.com/photo-1490806843957-31f4c9a91c65?w=400',
    'https://images.unsplash.com/photo-1513581166391-887a96ddeafd?w=400',
    'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=400',
    'https://images.unsplash.com/photo-1533104816931-20fa691ff6ca?w=400',
    'https://images.unsplash.com/photo-1503152394-c571994fd383?w=400',
    'https://images.unsplash.com/photo-1508009603885-50cf7c579365?w=400',
    'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=400',
    'https://images.unsplash.com/photo-1542718610-a1d656d1884c?w=400',
    'https://images.unsplash.com/photo-1431274172761-fca41d930114?w=400',
    'https://images.unsplash.com/photo-1548013146-72479768bada?w=400',
    'https://images.unsplash.com/photo-1507608616759-54f48f0af0ee?w=400',
    'https://images.unsplash.com/photo-1483683804023-6ccdb62f86ef?w=400',
    'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=400',
    'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=400',
    'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?w=400',
    'https://images.unsplash.com/photo-1523906834658-6e24ef2386f9?w=400',
    'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=400',
    'https://images.unsplash.com/photo-1519046904884-53103b34b206?w=400',
    'https://images.unsplash.com/photo-1527004013197-933c4bb611b3?w=400',
    'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?w=400',
    'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=400',
    'https://images.unsplash.com/photo-1484399172022-72a90b12e3c1?w=400',
    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
    'https://images.unsplash.com/photo-1473496169904-658ba7c44d8a?w=400',
    'https://images.unsplash.com/photo-1505832018823-50331d70d237?w=400',
    'https://images.unsplash.com/photo-1504893524553-b855bce32c67?w=400',
    'https://images.unsplash.com/photo-1496372412473-e8548ffd82bc?w=400',
    'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=400',
    'https://images.unsplash.com/photo-1476900543704-4312b78632f8?w=400',
    'https://images.unsplash.com/photo-1482192505345-5655af888cc4?w=400',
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
        itemCount: sampleImages.length,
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
                  sampleImages[index],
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
