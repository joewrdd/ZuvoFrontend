import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';

class PostInfoController extends GetxController {
  static PostInfoController get instance => Get.find();

  var selectedAssets = <AssetEntity>[].obs;

  void setSelectedAssets(List<AssetEntity> assets) {
    selectedAssets.value = assets;
  }

  void clearSelectedAssets() {
    selectedAssets.clear();
  }
}
