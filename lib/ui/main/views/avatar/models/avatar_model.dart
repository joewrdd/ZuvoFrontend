class AvatarModel {
  final String id;
  final String userId;
  final String? imageUrl;
  final String? designId;
  final Map<String, dynamic>? customizations;
  final bool isDefault;
  final DateTime createdAt;
  final DateTime updatedAt;

  AvatarModel({
    required this.id,
    required this.userId,
    this.imageUrl,
    this.designId,
    this.customizations,
    required this.isDefault,
    required this.createdAt,
    required this.updatedAt,
  });

  static AvatarModel empty() => AvatarModel(
    id: '',
    userId: '',
    isDefault: true,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  bool get hasImage => imageUrl != null && imageUrl!.isNotEmpty;

  bool get hasDesign => designId != null && designId!.isNotEmpty;

  bool get isCustomized => customizations != null && customizations!.isNotEmpty;

  factory AvatarModel.fromJson(Map<String, dynamic> json) => AvatarModel(
    id: json['id'] as String,
    userId: json['user_id'] as String,
    imageUrl: json['image_url'] as String?,
    designId: json['design_id'] as String?,
    customizations: json['customizations'] as Map<String, dynamic>?,
    isDefault: json['is_default'] as bool? ?? true,
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
  );

  Map<String, dynamic> toJson() => {
    'image_url': imageUrl,
    'design_id': designId,
    'customizations': customizations,
    'is_default': isDefault,
  };

  AvatarModel copyWith({
    String? id,
    String? userId,
    String? imageUrl,
    String? designId,
    Map<String, dynamic>? customizations,
    bool? isDefault,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AvatarModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      imageUrl: imageUrl ?? this.imageUrl,
      designId: designId ?? this.designId,
      customizations: customizations ?? this.customizations,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
