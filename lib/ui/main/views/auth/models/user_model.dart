class UserModel {
  final String id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String? bio;
  final DateTime? dateOfBirth;
  final String? location;
  final String? website;
  final String? profilePictureUrl;
  final String? coverPhotoUrl;
  final bool verified;
  final bool privateAccount;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastActiveAt;
  final DateTime? deletedAt;

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.bio,
    this.dateOfBirth,
    this.location,
    this.website,
    this.profilePictureUrl,
    this.coverPhotoUrl,
    required this.verified,
    required this.privateAccount,
    required this.createdAt,
    required this.updatedAt,
    this.lastActiveAt,
    this.deletedAt,
  });

  static UserModel empty() => UserModel(
    id: '',
    username: '',
    email: '',
    firstName: '',
    lastName: '',
    verified: false,
    privateAccount: false,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  String get fullName => '$firstName $lastName'.trim();

  bool get isActive => deletedAt == null;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as String,
    username: json['username'] as String,
    email: json['email'] as String? ?? '',
    firstName: json['first_name'] as String,
    lastName: json['last_name'] as String,
    bio: json['bio'] as String?,
    dateOfBirth:
        json['date_of_birth'] != null
            ? DateTime.parse(json['date_of_birth'] as String).toUtc()
            : null,
    location: json['location'] as String?,
    website: json['website'] as String?,
    profilePictureUrl: json['profile_picture_url'] as String?,
    coverPhotoUrl: json['cover_photo_url'] as String?,
    verified: json['verified'] as bool? ?? false,
    privateAccount: json['private_account'] as bool? ?? false,
    createdAt: json['created_at'] != null 
        ? DateTime.parse(json['created_at'] as String).toUtc()
        : DateTime.now(),
    updatedAt: json['updated_at'] != null
        ? DateTime.parse(json['updated_at'] as String).toUtc()
        : DateTime.now(),
    lastActiveAt:
        json['last_active_at'] != null
            ? DateTime.parse(json['last_active_at'] as String).toUtc()
            : null,
    deletedAt:
        json['deleted_at'] != null
            ? DateTime.parse(json['deleted_at'] as String).toUtc()
            : null,
  );

  Map<String, dynamic> toJson() => {
    'username': username,
    'email': email,
    'first_name': firstName,
    'last_name': lastName,
    'bio': bio,
    'date_of_birth': dateOfBirth?.toIso8601String(),
    'location': location,
    'website': website,
    'profile_picture_url': profilePictureUrl,
    'cover_photo_url': coverPhotoUrl,
    'private_account': privateAccount,
  };

  UserModel copyWith({
    String? id,
    String? username,
    String? email,
    String? firstName,
    String? lastName,
    String? bio,
    DateTime? dateOfBirth,
    String? location,
    String? website,
    String? profilePictureUrl,
    String? coverPhotoUrl,
    bool? verified,
    bool? privateAccount,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastActiveAt,
    DateTime? deletedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      bio: bio ?? this.bio,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      location: location ?? this.location,
      website: website ?? this.website,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      coverPhotoUrl: coverPhotoUrl ?? this.coverPhotoUrl,
      verified: verified ?? this.verified,
      privateAccount: privateAccount ?? this.privateAccount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}
