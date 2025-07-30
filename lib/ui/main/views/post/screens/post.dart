import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_controller.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PostController());
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color:
                        isDark
                            ? ConstantColors.fourthLight.withValues(alpha: 0.15)
                            : ConstantColors.fourthDark.withValues(alpha: 0.15),
                    width: 0.5,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Icon(
                        Icons.close,
                        color: isDark ? Colors.white : Colors.black,
                        size: 28,
                      ),
                    ),
                    Text(
                      'New post',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'SFProDisplay',
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Next',
                        style: TextStyle(
                          color: ConstantColors.primary,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SFProDisplay',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                color: isDark ? Colors.black : Colors.white,
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 16),
                          Text('Loading gallery...'),
                        ],
                      ),
                    );
                  }

                  if (controller.errorMessage.value.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: ConstantColors.error,
                            size: 48,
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
                    future: _buildImageWidget(controller.selectedAsset.value!),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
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
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Text(
                    'Recents',
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'SFProDisplay',
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: isDark ? Colors.white : Colors.black,
                      size: 20,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => controller.toggleMultiSelectMode(),
                    child: Obx(
                      () => Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color:
                              controller.isMultiSelectMode.value
                                  ? ConstantColors.primary
                                  : (isDark ? Colors.white12 : Colors.black12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.library_add_check,

                          color:
                              controller.isMultiSelectMode.value
                                  ? Colors.white
                                  : (isDark ? Colors.white : Colors.black),
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 2,
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 2,
                    mainAxisSpacing: 2,
                    childAspectRatio: 1,
                  ),
                  itemCount: controller.galleryAssets.length,
                  itemBuilder: (context, index) {
                    final asset = controller.galleryAssets[index];
                    return GestureDetector(
                      onTap: () => controller.selectAsset(asset),
                      child: Obx(() {
                        final isSelected = controller.isAssetSelected(asset);
                        final selectionIndex = controller
                            .getAssetSelectionIndex(asset);

                        return Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border:
                                    isSelected
                                        ? Border.all(
                                          color: ConstantColors.primary,
                                          width:
                                              controller.isMultiSelectMode.value
                                                  ? 3
                                                  : 2,
                                        )
                                        : null,
                              ),
                              child: FutureBuilder<Widget>(
                                future: _buildThumbnailWidget(asset),
                                builder: (context, snapshot) {
                                  if (snapshot.hasData) {
                                    return snapshot.data!;
                                  }
                                  return Container(
                                    color: Colors.grey[300],
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            if (controller.isMultiSelectMode.value)
                              Positioned(
                                top: 8,
                                right: 6,
                                child: Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color:
                                        isSelected
                                            ? ConstantColors.primary
                                            : Colors.white.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color:
                                          isSelected
                                              ? ConstantColors.primary
                                              : Colors.grey,
                                      width: 2,
                                    ),
                                  ),
                                  child:
                                      isSelected
                                          ? Center(
                                            child: Text(
                                              '$selectionIndex',
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          )
                                          : null,
                                ),
                              ),
                          ],
                        );
                      }),
                    );
                  },
                );
              }),
            ),

            // Bottom Action Bar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color:
                        isDark
                            ? ConstantColors.fourthLight.withValues(alpha: 0.15)
                            : ConstantColors.fourthDark.withValues(alpha: 0.15),
                    width: 0.5,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionButton('POST', true, isDark),
                  _buildActionButton('STORY', false, isDark),
                  _buildActionButton('REEL', false, isDark),
                  _buildActionButton('LIVE', false, isDark),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String text, bool isSelected, bool isDark) {
    return Text(
      text,
      style: TextStyle(
        color:
            isSelected ? (isDark ? Colors.white : Colors.black) : Colors.grey,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        fontFamily: 'SFProDisplay',
      ),
    );
  }

  Future<Widget> _buildImageWidget(AssetEntity asset) async {
    final file = await asset.file;
    if (file != null) {
      return Image.file(
        file,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      );
    }
    return Container(color: Colors.grey);
  }

  Future<Widget> _buildThumbnailWidget(AssetEntity asset) async {
    final thumbnail = await asset.thumbnailDataWithSize(
      const ThumbnailSize.square(200),
    );
    if (thumbnail != null) {
      return Image.memory(
        thumbnail,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      );
    }
    return Container(color: Colors.grey);
  }
}
