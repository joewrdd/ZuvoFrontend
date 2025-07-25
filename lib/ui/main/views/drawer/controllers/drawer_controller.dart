import 'package:get/get.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';

class CustomDrawerController extends GetxController {
  static CustomDrawerController get instance => Get.find();

  final advancedDrawerController = AdvancedDrawerController();

  final _isDrawerOpen = false.obs;

  bool get isDrawerOpen => _isDrawerOpen.value;

  @override
  void onInit() {
    super.onInit();
    advancedDrawerController.addListener(_onDrawerChanged);
  }

  @override
  void onClose() {
    advancedDrawerController.removeListener(_onDrawerChanged);
    advancedDrawerController.dispose();
    super.onClose();
  }

  void handleMenuButtonPressed() {
    advancedDrawerController.showDrawer();
  }

  void toggleDrawer() {
    if (_isDrawerOpen.value) {
      advancedDrawerController.hideDrawer();
    } else {
      advancedDrawerController.showDrawer();
    }
  }

  void closeDrawer() {
    advancedDrawerController.hideDrawer();
  }

  void openDrawer() {
    advancedDrawerController.showDrawer();
  }

  void _onDrawerChanged() {
    _isDrawerOpen.value = advancedDrawerController.value.visible;
  }

  void navigateToHome() {
    closeDrawer();
  }

  void navigateToProfile() {
    closeDrawer();
  }

  void navigateToFavourites() {
    closeDrawer();
  }

  void navigateToSettings() {
    closeDrawer();
  }
}
