import '../api_client.dart';
import '../exceptions.dart';

class LikeRepository {
  final ApiClient _apiClient = ApiClient();

  // POST /posts/{post_id}/like
  Future<Map<String, dynamic>> togglePostLike(String postId) async {
    try {
      final response = await _apiClient.post('posts/$postId/like');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /posts/comments/{comment_id}/like
  Future<Map<String, dynamic>> toggleCommentLike(String commentId) async {
    try {
      final response = await _apiClient.post('posts/comments/$commentId/like');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(dynamic error) {
    if (error is AppException) {
      return error;
    }
    return FetchDataException('An unexpected error occurred: $error');
  }
}
