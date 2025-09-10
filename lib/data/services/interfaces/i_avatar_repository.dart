import '../../../ui/main/views/avatar/models/avatar_model.dart';

abstract class IAvatarRepository {
  Future<List<AvatarModel>> getAllAvatars({
    int skip = 0,
    int limit = 100,
    String? avatarType,
    bool availableOnly = false,
  });

  Future<AvatarModel> getAvatarById(String id);

  Future<List<UserAvatarModel>> getMyAvatars();

  Future<UserAvatarModel> purchaseAvatar(String avatarId);

  Future<void> activateAvatar(String avatarId);

  Future<List<String>> getAvatarTypes();

  Future<List<AvatarModel>> getAvatarsByType(String type);

  Future<List<AvatarModel>> getAvailableAvatars();
}