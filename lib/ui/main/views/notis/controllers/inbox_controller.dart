import 'package:get/get.dart';

enum InboxTab { All, Follows, Comments, Likes }

class TabItem {
  final String label;
  final InboxTab tab;

  const TabItem({required this.label, required this.tab});
}

class InboxController extends GetxController {
  static InboxController get instance => Get.find();

  final RxInt _selectedTabIndex = 0.obs;
  final RxInt _hoveredTabIndex = (-1).obs;
  final RxSet<String> _followedUsers = <String>{}.obs;

  final List<TabItem> tabs = const [
    TabItem(label: 'All', tab: InboxTab.All),
    TabItem(label: 'Follows', tab: InboxTab.Follows),
    TabItem(label: 'Comments', tab: InboxTab.Comments),
    TabItem(label: 'Likes', tab: InboxTab.Likes),
  ];

  int get selectedTabIndex => _selectedTabIndex.value;
  int get hoveredTabIndex => _hoveredTabIndex.value;
  InboxTab get selectedTab => tabs[selectedTabIndex].tab;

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

  bool isUserFollowed(String userId) => _followedUsers.contains(userId);

  void toggleFollowUser(String userId) {
    if (_followedUsers.contains(userId)) {
      _followedUsers.remove(userId);
    } else {
      _followedUsers.add(userId);
    }
  }
}
