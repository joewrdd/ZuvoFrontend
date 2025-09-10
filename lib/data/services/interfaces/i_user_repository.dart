abstract class IUserRepository {
  Future<Map<String, dynamic>> getUserByUsername(String username);

  Future<Map<String, dynamic>> getUserById(String userId);

  Future<Map<String, dynamic>> searchUsers(
    String query, {
    int skip = 0,
    int limit = 20,
  });

  Future<Map<String, dynamic>> getRecommendedUsers({
    int skip = 0,
    int limit = 10,
  });

  Future<Map<String, dynamic>> getPopularUsers({
    int skip = 0,
    int limit = 10,
  });

  Future<Map<String, dynamic>> getUsersByLocation(
    String location, {
    int skip = 0,
    int limit = 20,
  });

  Future<Map<String, dynamic>> getUserStatsOverview();
}