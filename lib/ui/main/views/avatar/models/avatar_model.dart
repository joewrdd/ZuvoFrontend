class AvatarModel {
  final String id;
  final String name;
  final String imageUrl;
  final String containerImageUrl;
  final double price;
  final String avatarType;
  final int available;
  final int total;
  final DateTime createdAt;
  final DateTime updatedAt;

  AvatarModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.containerImageUrl,
    required this.price,
    required this.avatarType,
    required this.available,
    required this.total,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AvatarModel.fromJson(Map<String, dynamic> json) {
    return AvatarModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['image_url'] as String,
      containerImageUrl: json['container_image_url'] as String,
      price: double.parse(json['price'].toString()), // Handle Decimal from backend
      avatarType: json['avatar_type'] as String,
      available: json['available'] as int,
      total: json['total'] as int,
      createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
      updatedAt: DateTime.parse(json['updated_at'] as String).toUtc(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image_url': imageUrl,
      'container_image_url': containerImageUrl,
      'price': price,
      'avatar_type': avatarType,
      'available': available,
      'total': total,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}

class UserAvatarModel {
  final String id;
  final AvatarModel avatar;
  final DateTime purchasedAt;
  final bool isActive;

  UserAvatarModel({
    required this.id,
    required this.avatar,
    required this.purchasedAt,
    required this.isActive,
  });

  factory UserAvatarModel.fromJson(Map<String, dynamic> json) {
    return UserAvatarModel(
      id: json['id'] as String,
      avatar: AvatarModel.fromJson(json['avatar'] as Map<String, dynamic>),
      purchasedAt: DateTime.parse(json['purchased_at'] as String).toUtc(),
      isActive: json['is_active'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'avatar': avatar.toJson(),
      'purchased_at': purchasedAt.toIso8601String(),
      'is_active': isActive,
    };
  }
}