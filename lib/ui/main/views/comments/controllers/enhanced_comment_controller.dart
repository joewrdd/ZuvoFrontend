import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/data/services/interfaces/i_post_repository.dart';
import 'package:zuvo/data/services/interfaces/i_like_repository.dart';
import 'package:zuvo/ui/main/views/post/models/comment_model.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/ui/main/views/auth/models/user_model.dart';
import 'package:zuvo/ui/main/views/home/controllers/home_feed_controller.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:zuvo/utils/local_storage/storage.dart';

class EnhancedCommentController extends GetxController {
  static EnhancedCommentController get instance => Get.find();

  final IPostRepository _postRepository = Get.find<IPostRepository>();
  final ILikeRepository _likeRepository = Get.find<ILikeRepository>();
  final AuthController _authController = AuthController.instance;
  final _localStorage = LocalStorage.instance();

  //----- Core State Management -----
  final RxList<CommentModel> _comments = <CommentModel>[].obs;
  final RxString _currentPostId = ''.obs;

  //----- UI Controllers -----
  final TextEditingController commentController = TextEditingController();
  final TextEditingController replyController = TextEditingController();
  final FocusNode commentFocusNode = FocusNode();
  final FocusNode replyFocusNode = FocusNode();

  //----- Loading States -----
  final RxBool _isLoading = false.obs;
  final RxBool _isLoadingMore = false.obs;
  final RxBool _isAddingComment = false.obs;
  final RxBool _isAddingReply = false.obs;
  final RxBool _isLikingComment = false.obs;
  final RxBool _isDeletingComment = false.obs;
  final RxBool _isEditingComment = false.obs;

  //----- UI State -----
  final RxSet<String> _expandedComments = <String>{}.obs;
  final RxSet<String> _likedComments = <String>{}.obs;
  final RxnString _replyingToCommentId = RxnString();
  final RxnString _replyingToUsername = RxnString();
  final RxnString _editingCommentId = RxnString();

  //----- Pagination -----
  final RxInt _currentPage = 0.obs;
  final RxBool _hasMoreComments = true.obs;
  final int _commentsPerPage = 20;

  //----- Error States -----
  final RxnString _errorMessage = RxnString();
  final RxnString _commentError = RxnString();
  final RxnString _replyError = RxnString();
  final RxBool _hasError = false.obs;

  //----- Form Keys -----
  final commentFormKey = GlobalKey<FormState>();
  final replyFormKey = GlobalKey<FormState>();

  //----- Constants -----
  final int maxCommentLength = 2200;
  final int maxReplyLength = 1000;

  //----- Getters -----
  bool get isLoading => _isLoading.value;
  bool get isLoadingMore => _isLoadingMore.value;
  bool get isAddingComment => _isAddingComment.value;
  bool get isAddingReply => _isAddingReply.value;
  bool get isLikingComment => _isLikingComment.value;
  bool get isDeletingComment => _isDeletingComment.value;
  bool get isEditingComment => _isEditingComment.value;

  List<CommentModel> get comments => _comments.toList();
  String get currentPostId => _currentPostId.value;

  bool get hasMoreComments => _hasMoreComments.value;
  bool get hasError => _hasError.value;
  String? get errorMessage => _errorMessage.value;
  String? get commentError => _commentError.value;
  String? get replyError => _replyError.value;

  bool get hasData => _comments.isNotEmpty;
  bool get isEmpty => _comments.isEmpty && !isLoading;

  bool get isReplying => _replyingToCommentId.value != null;
  String? get replyingToCommentId => _replyingToCommentId.value;
  String? get replyingToUsername => _replyingToUsername.value;
  String? get editingCommentId => _editingCommentId.value;

  UserModel? get currentUser => _authController.currentUser;

  bool get canAddComment =>
      currentUser != null &&
      commentController.text.trim().isNotEmpty &&
      !isAddingComment;

  bool get canAddReply =>
      currentUser != null &&
      replyController.text.trim().isNotEmpty &&
      !isAddingReply &&
      isReplying;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  @override
  void onClose() {
    commentController.dispose();
    replyController.dispose();
    commentFocusNode.dispose();
    replyFocusNode.dispose();
    super.onClose();
  }

  void _initializeController() {
    _clearErrors();
    LoggerHelper.info('EnhancedCommentController initialized');
  }

  //----- Initialize Comments for Post -----
  Future<void> initializeCommentsForPost(String postId) async {
    if (_currentPostId.value == postId && _comments.isNotEmpty) {
      LoggerHelper.info('Comments already loaded for post: $postId');
      return;
    }

    _currentPostId.value = postId;
    _currentPage.value = 0;
    _comments.clear();
    await loadComments();
  }

  //----- Load Comments -----
  Future<void> loadComments() async {
    if (_currentPostId.value.isEmpty) {
      LoggerHelper.error('No post ID set for loading comments');
      return;
    }

    try {
      _setLoading(true);
      _clearErrors();

      final response = await _postRepository.getPostComments(
        _currentPostId.value,
        skip: _currentPage.value * _commentsPerPage,
        limit: _commentsPerPage,
      );

      List<CommentModel> newComments = [];

      if (response is List) {
        newComments =
            (response)
                .map(
                  (json) => CommentModel.fromJson(json as Map<String, dynamic>),
                )
                .toList();
      } else if (response is Map<String, dynamic> &&
          response['comments'] != null) {
        final commentsData = response['comments'] as List;
        newComments =
            commentsData
                .map(
                  (json) => CommentModel.fromJson(json as Map<String, dynamic>),
                )
                .toList();
      }

      if (_currentPage.value == 0) {
        _comments.assignAll(newComments);
      } else {
        _comments.addAll(newComments);
      }

      _hasMoreComments.value = newComments.length >= _commentsPerPage;
      _loadCachedPreferences();

      LoggerHelper.info(
        'Loaded ${newComments.length} comments for post: ${_currentPostId.value}',
      );

      _setLoading(false);
    } catch (e) {
      _setLoading(false);
      _handleError('Failed to load comments', e);
    }
  }

  //----- Load More Comments -----
  Future<void> loadMoreComments() async {
    if (_isLoadingMore.value ||
        !_hasMoreComments.value ||
        _currentPostId.value.isEmpty) {
      return;
    }

    try {
      _setLoadingMore(true);
      _currentPage.value++;

      final response = await _postRepository.getPostComments(
        _currentPostId.value,
        skip: _currentPage.value * _commentsPerPage,
        limit: _commentsPerPage,
      );

      List<CommentModel> newComments = [];

      if (response is List) {
        newComments =
            (response)
                .map(
                  (json) => CommentModel.fromJson(json as Map<String, dynamic>),
                )
                .toList();
      } else if (response is Map<String, dynamic> &&
          response['comments'] != null) {
        final commentsData = response['comments'] as List;
        newComments =
            commentsData
                .map(
                  (json) => CommentModel.fromJson(json as Map<String, dynamic>),
                )
                .toList();
      }

      if (newComments.isNotEmpty) {
        _comments.addAll(newComments);
        _hasMoreComments.value = newComments.length >= _commentsPerPage;

        LoggerHelper.info('Loaded ${newComments.length} more comments');
      }

      _setLoadingMore(false);
    } catch (e) {
      _setLoadingMore(false);
      _currentPage.value--;
      _handleError('Failed to load more comments', e);
    }
  }

  //----- Add Comment -----
  Future<void> addComment() async {
    LoggerHelper.info(
      'Adding comment - canAdd: $canAddComment, user: ${currentUser?.id}, post: ${_currentPostId.value}',
    );

    if (!canAddComment || !_validateComment()) {
      LoggerHelper.warning('Comment validation failed');
      return;
    }

    try {
      _setAddingComment(true);
      _clearErrors();

      final content = commentController.text.trim();

      final response = await _postRepository.createComment(
        postId: _currentPostId.value,
        content: content,
      );

      final newComment = CommentModel.fromJson(response);
      _comments.insert(0, newComment);

      try {
        if (Get.isRegistered<HomeFeedController>()) {
          final homeFeedController = Get.find<HomeFeedController>();
          homeFeedController.incrementPostCommentCount(_currentPostId.value);
        }
      } catch (e) {
        LoggerHelper.error('Could not update home feed comment count', e);
      }

      commentController.clear();
      commentFocusNode.unfocus();

      _cacheCommentsData();
      _setAddingComment(false);

      LoggerHelper.info('Comment added successfully');
    } catch (e) {
      _setAddingComment(false);
      _handleCommentError('Failed to add comment', e);
    }
  }

  //----- Add Reply -----
  Future<void> addReply() async {
    if (!canAddReply ||
        !_validateReply() ||
        _replyingToCommentId.value == null) {
      LoggerHelper.warning('Reply validation failed');
      return;
    }

    try {
      _setAddingReply(true);
      _clearErrors();

      final content = replyController.text.trim();
      final parentCommentId = _replyingToCommentId.value!;

      final response = await _postRepository.createComment(
        postId: _currentPostId.value,
        content: content,
        parentCommentId: parentCommentId,
      );

      final newReply = CommentModel.fromJson(response);

      final commentIndex = _comments.indexWhere((c) => c.id == parentCommentId);
      if (commentIndex != -1) {
        final currentReplies = _comments[commentIndex].replies ?? [];
        final updatedComment = _comments[commentIndex].copyWith(
          replies: [...currentReplies, newReply],
        );
        _comments[commentIndex] = updatedComment;

        _expandedComments.add(parentCommentId);
      }

      cancelReply();
      _cacheCommentsData();
      _setAddingReply(false);

      LoggerHelper.info('Reply added successfully');
    } catch (e) {
      _setAddingReply(false);
      _handleReplyError('Failed to add reply', e);
    }
  }

  //----- Like/Unlike Comment -----
  Future<void> toggleCommentLike(String commentId) async {
    if (_isLikingComment.value) return;

    try {
      _setLikingComment(true);
      _clearErrors();

      final isCurrentlyLiked = _likedComments.contains(commentId);

      if (isCurrentlyLiked) {
        _likedComments.remove(commentId);
      } else {
        _likedComments.add(commentId);
      }

      _updateCommentLikeCount(commentId, !isCurrentlyLiked);

      //----- Call API -----
      final response = await _likeRepository.toggleCommentLike(commentId);

      if (response['is_liked'] != null) {
        if (response['is_liked']) {
          _likedComments.add(commentId);
        } else {
          _likedComments.remove(commentId);
        }
      }

      if (response['like_count'] != null) {
        _updateCommentLikeCount(
          commentId,
          response['is_liked'],
          response['like_count'],
        );
      }

      _cacheUserPreferences();
      _setLikingComment(false);
      LoggerHelper.info('Comment like toggled: $commentId');
    } catch (e) {
      _setLikingComment(false);

      if (_likedComments.contains(commentId)) {
        _likedComments.remove(commentId);
      } else {
        _likedComments.add(commentId);
      }
      _updateCommentLikeCount(commentId, _likedComments.contains(commentId));

      _handleError('Failed to like comment', e);
    }
  }

  //----- Toggle Replies Visibility -----
  void toggleReplies(String commentId) {
    if (_expandedComments.contains(commentId)) {
      _expandedComments.remove(commentId);
    } else {
      _expandedComments.add(commentId);
    }
    LoggerHelper.info('Toggled replies for comment: $commentId');
  }

  //----- Reply Management -----
  void startReply(String commentId, String username) {
    _replyingToCommentId.value = commentId;
    _replyingToUsername.value = username;
    replyController.text = '@$username ';

    Future.delayed(const Duration(milliseconds: 100), () {
      replyFocusNode.requestFocus();
      replyController.selection = TextSelection.fromPosition(
        TextPosition(offset: replyController.text.length),
      );
    });

    LoggerHelper.info('Started reply to comment: $commentId');
  }

  void cancelReply() {
    _replyingToCommentId.value = null;
    _replyingToUsername.value = null;
    replyController.clear();
    replyFocusNode.unfocus();
    _clearReplyError();
    LoggerHelper.info('Cancelled reply');
  }

  //----- Comment Editing -----
  void startEditComment(String commentId) {
    final comment = _comments.firstWhereOrNull((c) => c.id == commentId);
    if (comment != null && comment.user?.username == currentUser?.username) {
      _editingCommentId.value = commentId;
      commentController.text = comment.content;
      commentFocusNode.requestFocus();
      LoggerHelper.info('Started editing comment: $commentId');
    }
  }

  void cancelEditComment() {
    _editingCommentId.value = null;
    commentController.clear();
    commentFocusNode.unfocus();
    _clearCommentError();
    LoggerHelper.info('Cancelled comment edit');
  }

  Future<void> saveEditComment() async {
    final commentId = _editingCommentId.value;
    if (commentId == null || !_validateComment()) {
      LoggerHelper.warning('Comment validation failed');
      return;
    }

    try {
      _setEditingComment(true);
      _clearErrors();

      final content = commentController.text.trim();

      await _postRepository.updateComment(commentId, content: content);

      final index = _comments.indexWhere((c) => c.id == commentId);
      if (index != -1) {
        final updatedComment = _comments[index].copyWith(content: content);
        _comments[index] = updatedComment;
      }

      _editingCommentId.value = null;
      commentController.clear();
      commentFocusNode.unfocus();

      _cacheCommentsData();
      _setEditingComment(false);

      Get.snackbar(
        'Success',
        'Comment updated successfully',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );

      LoggerHelper.info('Comment edited successfully: $commentId');
    } catch (e) {
      _setEditingComment(false);
      _handleCommentError('Failed to update comment', e);
    }
  }

  //----- Delete Comment -----
  Future<void> deleteComment(String commentId) async {
    try {
      _setDeletingComment(true);
      _clearErrors();

      final result = await Get.dialog<bool>(
        AlertDialog(
          title: const Text('Delete Comment'),
          content: const Text(
            'Are you sure you want to delete this comment? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(result: false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Get.back(result: true),
              child: const Text('Delete'),
            ),
          ],
        ),
      );

      if (result == true) {
        await _postRepository.deleteComment(commentId);
        _comments.removeWhere((c) => c.id == commentId);
        _cacheCommentsData();

        Get.snackbar(
          'Success',
          'Comment deleted successfully',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );

        LoggerHelper.info('Comment deleted: $commentId');
      }

      _setDeletingComment(false);
    } catch (e) {
      _setDeletingComment(false);
      _handleError('Failed to delete comment', e);
    }
  }

  //----- Helper Methods -----
  bool areRepliesShown(String commentId) {
    return _expandedComments.contains(commentId);
  }

  bool isCommentLiked(String commentId) {
    return _likedComments.contains(commentId);
  }

  int getRepliesCount(String commentId) {
    final comment = _comments.firstWhereOrNull((c) => c.id == commentId);
    return comment?.replies?.length ?? 0;
  }

  String getTimeAgo(DateTime createdAt) {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'now';
    }
  }

  void _updateCommentLikeCount(
    String commentId,
    bool isLiked, [
    int? newCount,
  ]) {
    final index = _comments.indexWhere((c) => c.id == commentId);
    if (index != -1) {
      final currentLikes = _comments[index].likeCount ?? 0;
      final updatedLikes =
          newCount ??
          (isLiked
              ? currentLikes + 1
              : (currentLikes - 1).clamp(0, double.infinity).toInt());

      final updatedComment = _comments[index].copyWith(
        likeCount: updatedLikes,
        isLikedByUser: isLiked,
      );
      _comments[index] = updatedComment;
    }
  }

  //----- Validation -----
  bool _validateComment() {
    _clearCommentError();
    final error = _validateCommentText(commentController.text);
    if (error != null) {
      _commentError.value = error;
      return false;
    }
    return true;
  }

  bool _validateReply() {
    _clearReplyError();
    final error = _validateReplyText(replyController.text);
    if (error != null) {
      _replyError.value = error;
      return false;
    }
    return true;
  }

  String? _validateCommentText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Comment cannot be empty';
    }
    if (value.length > maxCommentLength) {
      return 'Comment is too long (max $maxCommentLength characters)';
    }
    return null;
  }

  String? _validateReplyText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Reply cannot be empty';
    }
    if (value.length > maxReplyLength) {
      return 'Reply is too long (max $maxReplyLength characters)';
    }
    return null;
  }

  String? validateComment(String? value) => _validateCommentText(value);
  String? validateReply(String? value) => _validateReplyText(value);

  //----- Caching -----
  void _cacheCommentsData() {
    try {
      final commentsJson = _comments.map((c) => c.toJson()).toList();
      _localStorage.saveData(
        'cached_comments_${_currentPostId.value}',
        commentsJson,
      );
    } catch (e) {
      LoggerHelper.error('Error caching comments data', e);
    }
  }

  void _cacheUserPreferences() {
    try {
      _localStorage.saveData('liked_comments', _likedComments.toList());
    } catch (e) {
      LoggerHelper.error('Error caching user preferences', e);
    }
  }

  void _loadCachedPreferences() {
    try {
      final likedComments =
          _localStorage.readData<List<String>>('liked_comments') ?? [];
      _likedComments.addAll(likedComments);
    } catch (e) {
      LoggerHelper.error('Error loading cached preferences', e);
    }
  }

  //----- Error Handling -----
  void _clearErrors() {
    _hasError.value = false;
    _errorMessage.value = null;
    _clearCommentError();
    _clearReplyError();
  }

  void _clearCommentError() {
    _commentError.value = null;
  }

  void _clearReplyError() {
    _replyError.value = null;
  }

  void _setError(String message) {
    _hasError.value = true;
    _errorMessage.value = message;
  }

  void _handleError(String message, dynamic error) {
    _setError(message);
    LoggerHelper.error('$message: $error');

    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.error.withValues(alpha: 0.1),
      colorText: Get.theme.colorScheme.error,
    );
  }

  void _handleCommentError(String message, dynamic error) {
    _commentError.value = message;
    LoggerHelper.error('$message: $error');
  }

  void _handleReplyError(String message, dynamic error) {
    _replyError.value = message;
    LoggerHelper.error('$message: $error');
  }

  //----- Loading State Setters -----
  void _setLoading(bool loading) {
    _isLoading.value = loading;
  }

  void _setLoadingMore(bool loadingMore) {
    _isLoadingMore.value = loadingMore;
  }

  void _setAddingComment(bool adding) {
    _isAddingComment.value = adding;
  }

  void _setAddingReply(bool adding) {
    _isAddingReply.value = adding;
  }

  void _setLikingComment(bool liking) {
    _isLikingComment.value = liking;
  }

  void _setDeletingComment(bool deleting) {
    _isDeletingComment.value = deleting;
  }

  void _setEditingComment(bool editing) {
    _isEditingComment.value = editing;
  }

  //----- Refresh -----
  Future<void> refreshComments() async {
    _currentPage.value = 0;
    _comments.clear();
    await loadComments();
  }
}
