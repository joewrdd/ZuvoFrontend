import '../../../utils/enums/enums.dart';

abstract class IPostRepository {
  Future<Map<String, dynamic>> createPost({
    required String content,
    List<String>? mediaUrls,
    List<String>? tags,
    PostVisibility visibility = PostVisibility.PUBLIC,
    String? location,
  });

  Future<Map<String, dynamic>> getPosts({
    int skip = 0,
    int limit = 20,
    String? userId,
  });

  Future<Map<String, dynamic>> getPost(String postId);

  Future<Map<String, dynamic>> updatePost(
    String postId, {
    String? content,
    List<String>? mediaUrls,
    List<String>? tags,
    PostVisibility? visibility,
  });

  Future<Map<String, dynamic>> deletePost(String postId);

  Future<Map<String, dynamic>> getShareLink(String postId);

  Future<Map<String, dynamic>> createComment({
    required String postId,
    required String content,
    String? parentCommentId,
  });

  Future<Map<String, dynamic>> getPostComments(
    String postId, {
    int skip = 0,
    int limit = 50,
  });

  Future<Map<String, dynamic>> updateComment(
    String commentId, {
    required String content,
  });

  Future<Map<String, dynamic>> deleteComment(String commentId);
}