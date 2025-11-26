import 'package:get/get.dart';
import 'package:zuvo/data/services/interfaces/i_follow_repository.dart';
import 'package:zuvo/data/services/interfaces/i_notifications_repository.dart';
import 'package:zuvo/data/services/interfaces/i_user_repository.dart';
import 'package:zuvo/ui/main/views/auth/models/user_model.dart';
import 'package:zuvo/ui/main/views/notis/models/notification_model.dart';
import 'package:zuvo/utils/logging/logger.dart';

enum InboxTab { All, Follows, Comments, Likes }

class TabItem {
  final String label;
  final InboxTab tab;

  const TabItem({required this.label, required this.tab});
}

class InboxController extends GetxController {
  static InboxController get instance => Get.find();

  final INotificationsRepository _notificationsRepository =
      Get.find<INotificationsRepository>();
  final IUserRepository _userRepository = Get.find<IUserRepository>();
  final IFollowRepository _followRepository = Get.find<IFollowRepository>();

  final Map<String, UserModel> _userCache = {};

  // ----- UI State -----
  final RxInt _selectedTabIndex = 0.obs;
  final RxInt _hoveredTabIndex = (-1).obs;
  final RxSet<String> _followedUsers = <String>{}.obs;
  final RxSet<String> _followingInProgress = <String>{}.obs;

  // ----- Notifications Data -----
  final RxList<NotificationModel> _allNotifications = <NotificationModel>[].obs;
  final RxList<NotificationModel> _filteredNotifications =
      <NotificationModel>[].obs;
  final RxInt _unreadCount = 0.obs;

  // ----- Loading States -----
  final RxBool _isLoading = false.obs;
  final RxBool _isLoadingMore = false.obs;
  final RxBool _hasMoreNotifications = true.obs;

  // ----- Error States -----
  final RxnString _errorMessage = RxnString();
  final RxBool _hasError = false.obs;

  // ----- Pagination -----
  final RxInt _currentPage = 0.obs;
  final int _notificationsPerPage = 20;

  final List<TabItem> tabs = const [
    TabItem(label: 'All', tab: InboxTab.All),
    TabItem(label: 'Follows', tab: InboxTab.Follows),
    TabItem(label: 'Comments', tab: InboxTab.Comments),
    TabItem(label: 'Likes', tab: InboxTab.Likes),
  ];

  // ----- Getters -----
  int get selectedTabIndex => _selectedTabIndex.value;
  int get hoveredTabIndex => _hoveredTabIndex.value;
  InboxTab get selectedTab => tabs[selectedTabIndex].tab;
  List<NotificationModel> get notifications => _filteredNotifications.toList();
  List<NotificationModel> get allNotifications => _allNotifications.toList();
  int get unreadCount => _unreadCount.value;
  bool get isLoading => _isLoading.value;
  bool get isLoadingMore => _isLoadingMore.value;
  bool get hasMoreNotifications => _hasMoreNotifications.value;
  bool get hasError => _hasError.value;
  String? get errorMessage => _errorMessage.value;
  bool get hasData => _allNotifications.isNotEmpty;
  bool get isEmpty => _allNotifications.isEmpty && !isLoading;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  void _initializeController() {
    _clearErrors();
    loadNotifications();
    loadUnreadCount();
    _loadFollowedUsers();
    LoggerHelper.info('InboxController initialized');
  }

  // ----- Load Followed Users -----
  Future<void> _loadFollowedUsers() async {
    try {
      final followingIds = await _userRepository.getUserFollowing();
      _followedUsers.assignAll(followingIds.toSet());
      LoggerHelper.info('Loaded ${followingIds.length} followed users');
    } catch (e) {
      LoggerHelper.error('Error loading followed users', e);
    }
  }

  // ----- Tab Management -----
  void selectTab(int index) {
    if (index >= 0 && index < tabs.length) {
      _selectedTabIndex.value = index;
      _filterNotifications();
      LoggerHelper.info('Selected tab: ${tabs[index].label}');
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

  // ----- Load Notifications -----
  Future<void> loadNotifications() async {
    if (_isLoading.value) return;

    try {
      _setLoading(true);
      _clearErrors();

      final response = await _notificationsRepository.getNotifications(
        skip: _currentPage.value * _notificationsPerPage,
        limit: _notificationsPerPage,
        unreadOnly: false,
      );

      List<NotificationModel> newNotifications = [];

      if (response['notifications'] != null) {
        final notificationsData = response['notifications'] as List;
        newNotifications =
            notificationsData
                .map(
                  (json) =>
                      NotificationModel.fromJson(json as Map<String, dynamic>),
                )
                .toList();
      }

      // Fetch user data for notifications that don't have relatedUser
      newNotifications = await _populateRelatedUsers(newNotifications);

      if (_currentPage.value == 0) {
        _allNotifications.assignAll(newNotifications);
      } else {
        _allNotifications.addAll(newNotifications);
      }

      _hasMoreNotifications.value =
          newNotifications.length >= _notificationsPerPage;
      _filterNotifications();

      LoggerHelper.info('Loaded ${newNotifications.length} notifications');
      _setLoading(false);
    } catch (e) {
      _setLoading(false);
      _handleError('Failed to load notifications', e);
    }
  }

  // ----- Populate Related Users -----
  Future<List<NotificationModel>> _populateRelatedUsers(
    List<NotificationModel> notifications,
  ) async {
    final userIdsToFetch = <String>{};
    for (final notif in notifications) {
      if (notif.relatedUserId != null &&
          notif.relatedUser == null &&
          !_userCache.containsKey(notif.relatedUserId)) {
        userIdsToFetch.add(notif.relatedUserId!);
      }
    }

    await Future.wait(
      userIdsToFetch.map((userId) => _fetchAndCacheUser(userId)),
    );

    return notifications.map((notif) {
      if (notif.relatedUserId != null && notif.relatedUser == null) {
        final cachedUser = _userCache[notif.relatedUserId];
        if (cachedUser != null) {
          return notif.copyWith(relatedUser: cachedUser);
        }
      }
      return notif;
    }).toList();
  }

  Future<void> _fetchAndCacheUser(String userId) async {
    try {
      final response = await _userRepository.getUserById(userId);
      final user = UserModel.fromJson(response);
      _userCache[userId] = user;
      LoggerHelper.info(
        'Fetched user: ${user.username}, profilePic: ${user.profilePictureUrl}',
      );
    } catch (e) {
      LoggerHelper.error('Failed to fetch user $userId', e);
    }
  }

  // ----- Load More Notifications -----
  Future<void> loadMoreNotifications() async {
    if (_isLoadingMore.value || !_hasMoreNotifications.value) return;

    try {
      _setLoadingMore(true);
      _currentPage.value++;

      final response = await _notificationsRepository.getNotifications(
        skip: _currentPage.value * _notificationsPerPage,
        limit: _notificationsPerPage,
        unreadOnly: false,
      );

      List<NotificationModel> newNotifications = [];

      if (response['notifications'] != null) {
        final notificationsData = response['notifications'] as List;
        newNotifications =
            notificationsData
                .map(
                  (json) =>
                      NotificationModel.fromJson(json as Map<String, dynamic>),
                )
                .toList();
      }

      if (newNotifications.isNotEmpty) {
        newNotifications = await _populateRelatedUsers(newNotifications);

        _allNotifications.addAll(newNotifications);
        _hasMoreNotifications.value =
            newNotifications.length >= _notificationsPerPage;
        _filterNotifications();

        LoggerHelper.info(
          'Loaded ${newNotifications.length} more notifications',
        );
      }

      _setLoadingMore(false);
    } catch (e) {
      _setLoadingMore(false);
      _currentPage.value--;
      _handleError('Failed to load more notifications', e);
    }
  }

  // ----- Load Unread Count -----
  Future<void> loadUnreadCount() async {
    try {
      final response = await _notificationsRepository.getUnreadCount();
      _unreadCount.value = response['count'] ?? 0;
      LoggerHelper.info('Unread notifications: ${_unreadCount.value}');
    } catch (e) {
      LoggerHelper.error('Failed to load unread count', e);
    }
  }

  // ----- Filter Notifications by Tab -----
  void _filterNotifications() {
    List<NotificationModel> filtered;

    switch (selectedTab) {
      case InboxTab.All:
        filtered = _allNotifications.toList();
        break;
      case InboxTab.Follows:
        filtered =
            _allNotifications
                .where((notification) => notification.isFollowNotification)
                .toList();
        break;
      case InboxTab.Comments:
        filtered =
            _allNotifications
                .where((notification) => notification.isCommentNotification)
                .toList();
        break;
      case InboxTab.Likes:
        filtered =
            _allNotifications
                .where((notification) => notification.isLikeNotification)
                .toList();
        break;
    }

    _filteredNotifications.assignAll(filtered);
    LoggerHelper.info(
      'Filtered ${filtered.length} notifications for tab: ${tabs[selectedTabIndex].label}',
    );
  }

  // ----- Mark Notification as Read -----
  Future<void> markNotificationAsRead(String notificationId) async {
    try {
      await _notificationsRepository.markNotificationAsRead(notificationId);

      final index = _allNotifications.indexWhere((n) => n.id == notificationId);
      if (index != -1 && !_allNotifications[index].read) {
        final updatedNotification = _allNotifications[index].copyWith(
          read: true,
        );
        _allNotifications[index] = updatedNotification;
        _filterNotifications();
        _unreadCount.value =
            (_unreadCount.value - 1).clamp(0, double.infinity).toInt();
      }

      LoggerHelper.info('Marked notification as read: $notificationId');
    } catch (e) {
      LoggerHelper.error('Failed to mark notification as read', e);
    }
  }

  // ----- Mark All Notifications as Read -----
  Future<void> markAllNotificationsAsRead() async {
    try {
      await _notificationsRepository.markAllNotificationsAsRead();

      for (int i = 0; i < _allNotifications.length; i++) {
        if (!_allNotifications[i].read) {
          _allNotifications[i] = _allNotifications[i].copyWith(read: true);
        }
      }
      _filterNotifications();
      _unreadCount.value = 0;

      LoggerHelper.info('Marked all notifications as read');
    } catch (e) {
      LoggerHelper.error('Failed to mark all notifications as read', e);
    }
  }

  // ----- Delete Notification -----
  Future<void> deleteNotification(String notificationId) async {
    try {
      await _notificationsRepository.deleteNotification(notificationId);

      final index = _allNotifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        final wasUnread = !_allNotifications[index].read;
        _allNotifications.removeAt(index);
        _filterNotifications();

        if (wasUnread) {
          _unreadCount.value =
              (_unreadCount.value - 1).clamp(0, double.infinity).toInt();
        }
      }

      LoggerHelper.info('Deleted notification: $notificationId');
    } catch (e) {
      LoggerHelper.error('Failed to delete notification', e);
    }
  }

  // ----- Refresh Notifications -----
  Future<void> refreshNotifications() async {
    _currentPage.value = 0;
    _allNotifications.clear();
    await loadNotifications();
    await loadUnreadCount();
  }

  // ----- Follow User Management -----
  bool isUserFollowed(String userId) => _followedUsers.contains(userId);

  Future<void> toggleFollowUser(String userId) async {
    if (userId.isEmpty || _followingInProgress.contains(userId)) return;

    try {
      _followingInProgress.add(userId);

      if (_followedUsers.contains(userId)) {
        await _followRepository.unfollowUser(userId);
        _followedUsers.remove(userId);
        LoggerHelper.info('Unfollowed user: $userId');
      } else {
        await _followRepository.followUser(userId);
        _followedUsers.add(userId);
        LoggerHelper.info('Followed user: $userId');
      }
    } catch (e) {
      LoggerHelper.error('Failed to toggle follow for user $userId', e);
    } finally {
      _followingInProgress.remove(userId);
    }
  }

  bool isFollowingInProgress(String userId) =>
      _followingInProgress.contains(userId);

  // ----- Helper Methods -----
  void _setLoading(bool loading) {
    _isLoading.value = loading;
  }

  void _setLoadingMore(bool loadingMore) {
    _isLoadingMore.value = loadingMore;
  }

  void _clearErrors() {
    _hasError.value = false;
    _errorMessage.value = null;
  }

  void _setError(String message) {
    _hasError.value = true;
    _errorMessage.value = message;
  }

  void _handleError(String message, dynamic error) {
    _setError(message);
    LoggerHelper.error('$message: $error');
  }
}
