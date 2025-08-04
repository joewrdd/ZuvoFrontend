import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';

class PostController extends GetxController {
  static PostController get instance => Get.find();

  var selectedAsset = Rx<AssetEntity?>(null);
  var selectedAssets = <AssetEntity>[].obs;
  var galleryAssets = <AssetEntity>[].obs;
  var isLoading = true.obs;
  var isMultiSelectMode = false.obs;
  var errorMessage = ''.obs;

  final int maxSelectCount = 10;

  @override
  void onInit() {
    super.onInit();
    loadGallery();
  }

  Future<void> loadGallery() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final PermissionState permission =
          await PhotoManager.requestPermissionExtend();

      if (permission.isAuth) {
        final List<AssetPathEntity> albums =
            await PhotoManager.getAssetPathList(
              type: RequestType.image,
              onlyAll: true,
            );

        if (albums.isNotEmpty) {
          final List<AssetEntity> assets = await albums[0].getAssetListPaged(
            page: 0,
            size: 100,
          );
          galleryAssets.value = assets;
          if (assets.isNotEmpty) {
            selectedAsset.value = assets[0];
            selectedAssets.add(assets[0]);
          } else {
            errorMessage.value = 'No images found in gallery';
          }
        } else {
          errorMessage.value = 'No photo albums found';
        }
      } else {
        errorMessage.value =
            permission.hasAccess
                ? 'Photo library access is limited'
                : 'Photo library access denied. Please enable it in Settings.';
      }
    } catch (e) {
      errorMessage.value = 'Failed to load gallery: ${e.toString()}';
      print('Gallery loading error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void toggleMultiSelectMode() {
    isMultiSelectMode.value = !isMultiSelectMode.value;

    if (!isMultiSelectMode.value) {
      if (selectedAssets.isNotEmpty) {
        selectedAsset.value = selectedAssets.first;
        selectedAssets.clear();
        selectedAssets.add(selectedAsset.value!);
      }
    }
  }

  void selectAsset(AssetEntity asset) {
    if (isMultiSelectMode.value) {
      if (selectedAssets.contains(asset)) {
        selectedAssets.remove(asset);

        if (selectedAsset.value == asset && selectedAssets.isNotEmpty) {
          selectedAsset.value = selectedAssets.first;
        } else if (selectedAssets.isEmpty) {
          selectedAsset.value = null;
        }
      } else {
        if (selectedAssets.length < maxSelectCount) {
          selectedAssets.add(asset);
          if (selectedAssets.length == 1) {
            selectedAsset.value = asset;
          }
        } else {
          Get.snackbar(
            'Limit Reached',
            'You can select up to $maxSelectCount images only',
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 2),
          );
        }
      }
    } else {
      selectedAsset.value = asset;
      selectedAssets.clear();
      selectedAssets.add(asset);
    }
  }

  bool isAssetSelected(AssetEntity asset) {
    return selectedAssets.contains(asset);
  }

  int getAssetSelectionIndex(AssetEntity asset) {
    return selectedAssets.indexOf(asset) + 1;
  }
}
