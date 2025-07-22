class AvatarDesignModel {
  final String id;
  final String name;
  final String description;
  final String? previewImageUrl;
  final String category;
  final Map<String, dynamic>? designConfig;
  final List<String> availableColors;
  final List<String> availableStyles;
  final bool isPremium;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  AvatarDesignModel({
    required this.id,
    required this.name,
    required this.description,
    this.previewImageUrl,
    required this.category,
    this.designConfig,
    required this.availableColors,
    required this.availableStyles,
    required this.isPremium,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  static AvatarDesignModel empty() => AvatarDesignModel(
    id: '',
    name: '',
    description: '',
    category: 'default',
    availableColors: [],
    availableStyles: [],
    isPremium: false,
    isActive: true,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  bool get hasPreview => previewImageUrl != null && previewImageUrl!.isNotEmpty;

  bool get hasColors => availableColors.isNotEmpty;

  bool get hasStyles => availableStyles.isNotEmpty;

  bool get isFree => !isPremium;

  factory AvatarDesignModel.fromJson(Map<String, dynamic> json) =>
      AvatarDesignModel(
        id: json['id'] as String,
        name: json['name'] as String,
        description: json['description'] as String,
        previewImageUrl: json['preview_image_url'] as String?,
        category: json['category'] as String,
        designConfig: json['design_config'] as Map<String, dynamic>?,
        availableColors:
            json['available_colors'] != null
                ? List<String>.from(json['available_colors'] as List)
                : [],
        availableStyles:
            json['available_styles'] != null
                ? List<String>.from(json['available_styles'] as List)
                : [],
        isPremium: json['is_premium'] as bool? ?? false,
        isActive: json['is_active'] as bool? ?? true,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
      );

  Map<String, dynamic> toJson() => {
    'name': name,
    'description': description,
    'preview_image_url': previewImageUrl,
    'category': category,
    'design_config': designConfig,
    'available_colors': availableColors,
    'available_styles': availableStyles,
    'is_premium': isPremium,
    'is_active': isActive,
  };

  AvatarDesignModel copyWith({
    String? id,
    String? name,
    String? description,
    String? previewImageUrl,
    String? category,
    Map<String, dynamic>? designConfig,
    List<String>? availableColors,
    List<String>? availableStyles,
    bool? isPremium,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AvatarDesignModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      previewImageUrl: previewImageUrl ?? this.previewImageUrl,
      category: category ?? this.category,
      designConfig: designConfig ?? this.designConfig,
      availableColors: availableColors ?? this.availableColors,
      availableStyles: availableStyles ?? this.availableStyles,
      isPremium: isPremium ?? this.isPremium,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
