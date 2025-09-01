import 'package:get/get.dart';

enum AvatarTab { outfits, favorites }

class TabItem {
  final String label;
  final AvatarTab tab;

  const TabItem({required this.label, required this.tab});
}

class AvatarEditController extends GetxController {
  static AvatarEditController get instance => Get.find();

  final RxInt _selectedTabIndex = 0.obs;
  final RxInt _hoveredTabIndex = (-1).obs;

  final List<TabItem> tabs = const [
    TabItem(label: 'Outfits', tab: AvatarTab.outfits),
    TabItem(label: 'Favorites', tab: AvatarTab.favorites),
  ];

  int get selectedTabIndex => _selectedTabIndex.value;
  int get hoveredTabIndex => _hoveredTabIndex.value;
  AvatarTab get selectedTab => tabs[selectedTabIndex].tab;

  void selectTab(int index) {
    if (index >= 0 && index < tabs.length) {
      _selectedTabIndex.value = index;
    }
  }

  void setHoveredTab(int index) {
    _hoveredTabIndex.value = index;
  }

  void clearHoveredTab() {
    _hoveredTabIndex.value = -1;
  }

  bool isTabActive(int index) => selectedTabIndex == index;
  bool isTabHovered(int index) => hoveredTabIndex == index;
}
