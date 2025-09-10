abstract class ILikeRepository {
  Future<Map<String, dynamic>> togglePostLike(String postId);

  Future<Map<String, dynamic>> toggleCommentLike(String commentId);
}