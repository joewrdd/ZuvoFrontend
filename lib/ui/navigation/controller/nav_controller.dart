import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/home/screens/home.dart';
import 'package:zuvo/ui/main/views/notis/screens/inbox.dart';
import 'package:zuvo/ui/main/views/search/screens/search.dart';
import 'package:zuvo/ui/main/views/post/screens/post.dart';
import 'package:zuvo/ui/main/views/chat/screens/chat.dart';

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const SearchScreen(),
    Container(),
    const ChatScreen(),
    const InboxScreen(),
  ];

  void handleTabSelection(BuildContext context, int index) {
    if (index == 2) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        enableDrag: false,
        builder: (context) => const PostScreen(),
      );
    } else {
      selectedIndex.value = index;
    }
  }
}
