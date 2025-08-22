import 'package:get/get.dart';

class AvatarCoreController extends GetxController {
  static AvatarCoreController get instance => Get.find();
  
  final RxBool _isShopMode = true.obs;
  
  bool get isShopMode => _isShopMode.value;
  
  void switchToShop() => _isShopMode.value = true;
  void switchToEdit() => _isShopMode.value = false;
}
