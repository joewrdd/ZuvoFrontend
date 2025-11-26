import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:path/path.dart' as path;
import 'package:share_plus/share_plus.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_edit_controller.dart';
import 'package:zuvo/utils/constants/images.dart';

class HelperFunctions {
  // ignore: body_might_complete_normally_nullable
  static Map<String, dynamic>? getColor(String value) {}

  static void showSnackBar(String message) {
    ScaffoldMessenger.of(
      Get.context!,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  static void showAlert(String title, String message) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  static void navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    } else {
      return '${text.substring(0, maxLength)}...';
    }
  }

  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Size screenSize() {
    return MediaQuery.of(Get.context!).size;
  }

  static double screenHeight() {
    return MediaQuery.of(Get.context!).size.height;
  }

  static double screenWidth() {
    return MediaQuery.of(Get.context!).size.width;
  }

  static String getFormattedDate(
    DateTime date, {
    String format = 'dd MMM yyyy',
  }) {
    return DateFormat(format).format(date);
  }

  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  static List<Widget> wrapWidgets(List<Widget> widgets, int rowSize) {
    final wrappedList = <Widget>[];
    for (var i = 0; i < widgets.length; i += rowSize) {
      final rowChildren = widgets.sublist(
        i,
        i + rowSize > widgets.length ? widgets.length : i + rowSize,
      );
      wrappedList.add(Row(children: rowChildren));
    }
    return wrappedList;
  }

  static void showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
    );
  }

  //----- Post Creation Helper Methods -----
  static String generatePostId() {
    return 'post_${DateTime.now().millisecondsSinceEpoch}_${generateRandomString(6)}';
  }

  static String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => chars.codeUnitAt(
          (chars.length * (DateTime.now().microsecond / 1000000)).floor(),
        ),
      ),
    );
  }

  static String generateFileName(
    AssetType assetType,
    int index,
    String extension,
  ) {
    final type = assetType == AssetType.video ? 'video' : 'image';
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '${type}_${index}_$timestamp$extension';
  }

  static String getContentType(AssetType assetType, String extension) {
    if (assetType == AssetType.video) {
      switch (extension) {
        case '.mp4':
          return 'video/mp4';
        case '.mov':
          return 'video/quicktime';
        case '.avi':
          return 'video/x-msvideo';
        default:
          return 'video/mp4';
      }
    } else {
      switch (extension) {
        case '.jpg':
        case '.jpeg':
          return 'image/jpeg';
        case '.png':
          return 'image/png';
        case '.gif':
          return 'image/gif';
        case '.webp':
          return 'image/webp';
        default:
          return 'image/jpeg';
      }
    }
  }

  static bool validateFileSize(
    File file,
    AssetType assetType, {
    int maxImageSize = 100 * 1024 * 1024, // 100MB for images
    int maxVideoSize = 4 * 1024 * 1024 * 1024, // 4GB for videos
  }) {
    final fileSize = file.lengthSync();

    if (assetType == AssetType.video) {
      return fileSize <= maxVideoSize;
    } else {
      return fileSize <= maxImageSize;
    }
  }

  static String getFileSizeErrorMessage(AssetType assetType) {
    if (assetType == AssetType.video) {
      return 'Video file too large. Maximum size is 4GB.';
    } else {
      return 'Image file too large. Maximum size is 100MB.';
    }
  }

  static String getFileExtension(String filePath) {
    return path.extension(filePath).toLowerCase();
  }

  static String getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 7) {
      return getFormattedDate(dateTime, format: 'MMM dd');
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'now';
    }
  }

  static Future<void> shareContent(String content) async {
    try {
      await Share.share(content);
    } catch (e) {
      showToast('Failed to share content');
    }
  }

  //----- URL Validation Helper Methods -----

  /// Validates URL and returns null for invalid/demo URLs to prevent 404 errors
  /// Accepts Firebase URLs and other valid image hosting URLs
  /// Skips example.com, placeholder, localhost URLs (demo data)
  static String? getValidImageUrl(String? url) {
    if (url == null || url.trim().isEmpty) return null;

    // Skip invalid URLs (demo data) to prevent 404 errors
    if (url.contains('example.com') ||
        url.contains('placeholder') ||
        url.contains('localhost') ||
        (!url.startsWith('http://') && !url.startsWith('https://'))) {
      return null;
    }

    return url;
  }

  //----- Avatar Helper Methods -----

  static const String _currentAvatarKey = 'current_avatar_path';

  /// Reactive avatar path for real-time updates across the app
  static final RxString currentAvatarPath = RxString(
    ConstantImages.zuvDesignMain,
  );

  /// Initialize avatar path from storage (call on app startup)
  static void initializeAvatarPath() {
    try {
      final storage = GetStorage();
      final storedPath = storage.read(_currentAvatarKey);
      if (storedPath != null && storedPath is String && storedPath.isNotEmpty) {
        currentAvatarPath.value = storedPath;
      }
    } catch (e) {
      // Storage error, use default
    }
  }

  /// Clear avatar path (call on logout)
  static void clearAvatarPath() {
    currentAvatarPath.value = ConstantImages.zuvDesignMain;
  }

  /// Converts a database image URL to an asset path
  /// Example: "/static/designs/16.png" -> "assets/static/designs/16.png"
  static String getAssetPathFromUrl(String imageUrl) {
    return 'assets/${imageUrl.replaceFirst(RegExp(r'^/+'), '')}';
  }

  /// Saves the currently wearing avatar path to local storage and updates reactive state
  static void saveCurrentAvatarPath(String imageUrl) {
    try {
      final assetPath = getAssetPathFromUrl(imageUrl);
      GetStorage().write(_currentAvatarKey, assetPath);
      currentAvatarPath.value = assetPath; // Update reactive state
    } catch (e) {
      // Storage error, ignore
    }
  }

  /// Gets the currently wearing avatar image path, with fallback to default
  static String getCurrentAvatarPath() {
    // Return reactive value if set
    if (currentAvatarPath.value != ConstantImages.zuvDesignMain) {
      return currentAvatarPath.value;
    }

    try {
      // First check local storage for persisted avatar
      final storage = GetStorage();
      final storedPath = storage.read(_currentAvatarKey);
      if (storedPath != null && storedPath is String) {
        currentAvatarPath.value = storedPath;
        return storedPath;
      }

      // If no stored path, try to get from controller
      if (Get.isRegistered<AvatarEditController>()) {
        final controller = Get.find<AvatarEditController>();
        final currentAvatar = controller.currentlyWearing;
        if (currentAvatar != null) {
          final avatarPath = getAssetPathFromUrl(currentAvatar.avatar.imageUrl);
          // Save it for next time
          saveCurrentAvatarPath(currentAvatar.avatar.imageUrl);
          return avatarPath;
        }
      }
    } catch (e) {
      // Controller not available or error occurred, use fallback
    }
    return ConstantImages.zuvDesignMain; // Fallback to default
  }

  /// Reactive widget builder for current avatar - automatically updates when avatar changes
  static Widget buildCurrentAvatarImage({
    required double width,
    required double height,
    BoxFit fit = BoxFit.cover,
    Widget? errorWidget,
  }) {
    return Obx(
      () => Image.asset(
        currentAvatarPath.value.isNotEmpty
            ? currentAvatarPath.value
            : ConstantImages.zuvDesignMain,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ??
              Image.asset(
                ConstantImages.zuvDesignMain,
                width: width,
                height: height,
                fit: fit,
              );
        },
      ),
    );
  }
}
