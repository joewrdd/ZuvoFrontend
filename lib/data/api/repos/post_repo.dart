import '../exceptions.dart';
import '../../../utils/enums/enums.dart';
import '../../../utils/constants/apis.dart';
import '../../services/interfaces/i_post_repository.dart';
import '../../services/interfaces/i_api_client.dart';

class PostRepository implements IPostRepository {
  final IApiClient _apiClient;

  PostRepository(this._apiClient);

  // =====================
  // POST ENDPOINTS
  // =====================

  // POST /posts/
  @override
  Future<Map<String, dynamic>> createPost({
    required String content,
    List<String>? mediaUrls,
    List<String>? tags,
    PostVisibility visibility = PostVisibility.PUBLIC,
    String? location,
  }) async {
    try {
      final response = await _apiClient.post(
        'posts/',
        data: {
          'content': content,
          'media_urls': mediaUrls ?? [],
          'post_type':
              mediaUrls != null && mediaUrls.isNotEmpty ? 'image' : 'text',
          'visibility': visibility.value.toLowerCase(),
          'location': location,
        },
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /posts/
  @override
  Future<dynamic> getPosts({
    int skip = 0,
    int limit = 20,
    String? userId,
  }) async {
    try {
      Map<String, dynamic> queryParameters = {'skip': skip, 'limit': limit};

      if (userId != null) {
        queryParameters['user_id'] = userId;
      }

      final response = await _apiClient.get(
        'posts/',
        queryParameters: queryParameters,
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /posts/{post_id}
  @override
  Future<Map<String, dynamic>> getPost(String postId) async {
    try {
      final response = await _apiClient.get('posts/$postId/');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PUT /posts/{post_id}
  @override
  Future<Map<String, dynamic>> updatePost(
    String postId, {
    String? content,
    List<String>? mediaUrls,
    List<String>? tags,
    PostVisibility? visibility,
  }) async {
    try {
      final Map<String, dynamic> data = {};

      if (content != null) data['content'] = content;
      if (mediaUrls != null) data['media_urls'] = mediaUrls;
      if (tags != null) data['tags'] = tags;
      if (visibility != null) data['visibility'] = visibility.value;

      final response = await _apiClient.put('posts/$postId/', data: data);
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE /posts/{post_id}
  @override
  Future<Map<String, dynamic>> deletePost(String postId) async {
    try {
      final response = await _apiClient.delete(APIConstants.deletePost(postId));
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /posts/{post_id}/share
  @override
  Future<Map<String, dynamic>> getShareLink(String postId) async {
    try {
      final response = await _apiClient.get('posts/$postId/share/');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // =====================
  // COMMENT ENDPOINTS
  // =====================

  // POST /posts/{post_id}/comments
  @override
  Future<Map<String, dynamic>> createComment({
    required String postId,
    required String content,
    String? parentCommentId,
  }) async {
    try {
      final response = await _apiClient.post(
        'posts/$postId/comments',
        data: {
          'post_id': postId,
          'content': content,
          if (parentCommentId != null) 'parent_comment_id': parentCommentId,
        },
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /posts/{post_id}/comments
  @override
  Future<dynamic> getPostComments(
    String postId, {
    int skip = 0,
    int limit = 50,
  }) async {
    try {
      final response = await _apiClient.get(
        'posts/$postId/comments',
        queryParameters: {'skip': skip, 'limit': limit},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PUT /posts/comments/{comment_id}
  @override
  Future<Map<String, dynamic>> updateComment(
    String commentId, {
    required String content,
  }) async {
    try {
      final response = await _apiClient.put(
        'posts/comments/$commentId',
        data: {'content': content},
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE /posts/comments/{comment_id}
  @override
  Future<Map<String, dynamic>> deleteComment(String commentId) async {
    try {
      final response = await _apiClient.delete('posts/comments/$commentId');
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
