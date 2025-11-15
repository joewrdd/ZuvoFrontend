import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

final Map<String, Future<Widget>> _thumbnailCache = {};
final Map<String, Future<Widget>> _imageCache = {};

void clearPhotoCache() {
  _thumbnailCache.clear();
  _imageCache.clear();
}

Future<Widget> buildImageWidget(AssetEntity asset, BuildContext context) async {
  final cacheKey = asset.id;
  
  if (_imageCache.containsKey(cacheKey)) {
    return await _imageCache[cacheKey]!;
  }

  final future = _buildImageWidgetInternal(asset, context);
  _imageCache[cacheKey] = future;
  return await future;
}

Future<Widget> _buildImageWidgetInternal(AssetEntity asset, BuildContext context) async {
  final isDark = HelperFunctions.isDarkMode(context);
  try {
    final file = await asset.file;
    if (file != null) {
      return Image.file(
        file,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color:
                isDark
                    ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
                    : ConstantColors.grey.withValues(alpha: 0.75),
            child: Center(
              child: Icon(
                HugeIcons.strokeRoundedRssError,
                size: 48,
                color:
                    isDark
                        ? ConstantColors.darkerGrey
                        : ConstantColors.darkGrey,
              ),
            ),
          );
        },
      );
    }
    return Container(
      color:
          isDark
              ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
              : ConstantColors.grey.withValues(alpha: 0.75),
      child: Center(
        child: Icon(
          HugeIcons.strokeRoundedRssError,
          size: 48,
          color: isDark ? ConstantColors.darkerGrey : ConstantColors.darkGrey,
        ),
      ),
    );
  } catch (e) {
    return Container(
      color:
          isDark
              ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
              : ConstantColors.grey.withValues(alpha: 0.75),
      child: Center(
        child: Icon(
          HugeIcons.strokeRoundedRssError,
          size: 48,
          color: isDark ? ConstantColors.darkerGrey : ConstantColors.darkGrey,
        ),
      ),
    );
  }
}

Future<Widget> buildThumbnailWidget(
  AssetEntity asset,
  BuildContext context,
) async {
  final cacheKey = asset.id;
  
  if (_thumbnailCache.containsKey(cacheKey)) {
    return await _thumbnailCache[cacheKey]!;
  }

  final future = _buildThumbnailWidgetInternal(asset, context);
  _thumbnailCache[cacheKey] = future;
  return await future;
}

Future<Widget> _buildThumbnailWidgetInternal(
  AssetEntity asset,
  BuildContext context,
) async {
  final isDark = HelperFunctions.isDarkMode(context);
  try {
    final thumbnail = await asset.thumbnailDataWithSize(
      const ThumbnailSize.square(200),
    );
    if (thumbnail != null) {
      return Image.memory(
        thumbnail,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color:
                isDark
                    ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
                    : ConstantColors.grey.withValues(alpha: 0.75),
            child: Center(
              child: Icon(
                HugeIcons.strokeRoundedRssError,
                size: 24,
                color:
                    isDark
                        ? ConstantColors.darkerGrey
                        : ConstantColors.darkGrey,
              ),
            ),
          );
        },
      );
    }
    return Container(
      color:
          isDark
              ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
              : ConstantColors.grey.withValues(alpha: 0.75),
      child: Center(
        child: Icon(
          HugeIcons.strokeRoundedRssError,
          size: 24,
          color: isDark ? ConstantColors.darkerGrey : ConstantColors.darkGrey,
        ),
      ),
    );
  } catch (e) {
    return Container(
      color:
          isDark
              ? ConstantColors.darkerGrey.withValues(alpha: 0.25)
              : ConstantColors.grey.withValues(alpha: 0.75),
      child: Center(
        child: Icon(
          HugeIcons.strokeRoundedRssError,
          size: 24,
          color: isDark ? ConstantColors.darkerGrey : ConstantColors.darkGrey,
        ),
      ),
    );
  }
}
