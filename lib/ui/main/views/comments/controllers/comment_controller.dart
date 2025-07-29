import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/comments/dummy/dummy_comments.dart';

class CommentController extends GetxController {
  static CommentController get instance => Get.find();

  var comments = <CommentModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadComments();
  }

  void loadComments() {
    comments.value = DummyComments.getDummyComments();
  }

  void toggleReplies(String commentId) {
    final commentIndex = comments.indexWhere(
      (comment) => comment.id == commentId,
    );
    if (commentIndex != -1) {
      final comment = comments[commentIndex];
      comments[commentIndex] = comment.copyWith(
        showReplies: !comment.showReplies,
      );
    }
  }

  int getRepliesCount(String commentId) {
    final comment = comments.firstWhereOrNull(
      (comment) => comment.id == commentId,
    );
    return comment?.replies.length ?? 0;
  }

  bool areRepliesShown(String commentId) {
    final comment = comments.firstWhereOrNull(
      (comment) => comment.id == commentId,
    );
    return comment?.showReplies ?? false;
  }
}
