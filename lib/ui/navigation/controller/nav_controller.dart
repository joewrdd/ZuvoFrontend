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
    const PostScreen(),
    const InboxScreen(),
    const ChatScreen(),
  ];
}
