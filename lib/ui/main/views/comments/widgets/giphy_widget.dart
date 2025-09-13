import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:giphy_get/giphy_get.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/ui/main/views/comments/controllers/giphy_controller.dart';

class GiphyWidget extends StatelessWidget {
  final Function(GiphyGif) onGifSelected;

  const GiphyWidget({super.key, required this.onGifSelected});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GiphyController());
    final searchController = TextEditingController();
    final scrollController = ScrollController();

    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        controller.loadMoreGifs();
      }
    });

    final isDark = HelperFunctions.isDarkMode(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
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
      child: Column(
        children: [
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(40),
                border: Border.all(
                  color:
                      isDark
                          ? ConstantColors.darkerGrey.withValues(alpha: 0.2)
                          : ConstantColors.darkGrey.withValues(alpha: 0.2),
                  width: 0.5,
                ),
              ),
              child: TextField(
                controller: searchController,
                cursorColor: ConstantColors.primary,
                cursorHeight: 15,
                onSubmitted: controller.searchGifs,
                decoration: InputDecoration(
                  hintText: 'Search GIFs...',
                  hintStyle: TextStyle(
                    color:
                        isDark
                            ? ConstantColors.darkGrey.withValues(alpha: 0.5)
                            : ConstantColors.primaryGrey.withValues(alpha: 0.5),
                    fontSize: 14,
                    fontFamily: 'SFProDisplay',
                  ),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  fillColor: Colors.transparent,
                  filled: true,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  suffixIcon: IconButton(
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    onPressed:
                        () => controller.searchGifs(searchController.text),
                    icon: Icon(
                      LucideIcons.search,
                      size: 20,
                      color:
                          isDark
                              ? ConstantColors.darkGrey
                              : ConstantColors.primaryGrey,
                    ),
                  ),
                ),
                style: TextStyle(
                  color: isDark ? ConstantColors.light : ConstantColors.dark,
                  fontSize: 14,
                  fontFamily: 'SFProDisplay',
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Obx(() {
            return controller.currentQuery.value.isEmpty
                ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        'Trending',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color:
                              isDark
                                  ? ConstantColors.fourthLight
                                  : ConstantColors.fourthDark,
                          fontFamily: 'SFProDisplay',
                        ),
                      ),
                    ],
                  ),
                )
                : const SizedBox.shrink();
          }),
          Obx(() {
            return controller.currentQuery.value.isEmpty
                ? const SizedBox(height: 12)
                : const SizedBox.shrink();
          }),
          Expanded(
            child: Obx(() {
              final gifs = controller.gifs;
              final isLoading = controller.isLoading.value;
              final currentQuery = controller.currentQuery.value;

              if (gifs.isEmpty && !isLoading) {
                return Center(
                  child: Text(
                    currentQuery.isEmpty
                        ? 'No trending GIFs found'
                        : 'No GIFs found for "$currentQuery"',
                    style: TextStyle(
                      color:
                          isDark
                              ? ConstantColors.darkGrey
                              : ConstantColors.primaryGrey,
                      fontSize: 14,
                      fontFamily: 'SFProDisplay',
                    ),
                  ),
                );
              }

              return GridView.builder(
                controller: scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1.0,
                ),
                itemCount: gifs.length + (isLoading ? 2 : 0),
                itemBuilder: (context, index) {
                  if (index >= gifs.length) {
                    return Container(
                      decoration: BoxDecoration(
                        color:
                            isDark
                                ? ConstantColors.darkerGrey.withValues(
                                  alpha: 0.3,
                                )
                                : ConstantColors.grey.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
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
                    );
                  }
                  final gif = gifs[index];
                  return GestureDetector(
                    onTap: () {
                      onGifSelected(gif);
                      Get.back();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color:
                              isDark
                                  ? ConstantColors.darkerGrey.withValues(
                                    alpha: 0.2,
                                  )
                                  : ConstantColors.darkGrey.withValues(
                                    alpha: 0.2,
                                  ),
                          width: 0.5,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          gif.images?.original?.url ?? '',
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              color:
                                  isDark
                                      ? ConstantColors.darkerGrey.withValues(
                                        alpha: 0.3,
                                      )
                                      : ConstantColors.grey.withValues(
                                        alpha: 0.3,
                                      ),
                              child: const Center(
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
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color:
                                  isDark
                                      ? ConstantColors.darkerGrey.withValues(
                                        alpha: 0.3,
                                      )
                                      : ConstantColors.grey.withValues(
                                        alpha: 0.3,
                                      ),
                              child: Icon(
                                LucideIcons.imageOff,
                                color:
                                    isDark
                                        ? ConstantColors.darkGrey
                                        : ConstantColors.primaryGrey,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
