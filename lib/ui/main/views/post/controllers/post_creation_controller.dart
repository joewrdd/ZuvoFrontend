import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:zuvo/data/services/interfaces/i_post_repository.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/ui/main/views/post/models/location_model.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/utils/enums/enums.dart';
import 'package:zuvo/utils/validators/validation.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:zuvo/utils/local_storage/storage.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/future_widgets.dart';
import 'package:zuvo/ui/main/views/profile/controllers/profile_controller.dart';

class PostCreationController extends GetxController {
  static PostCreationController get instance => Get.find();

  final IPostRepository _postRepository = Get.find<IPostRepository>();
  final _localStorage = LocalStorage.instance();

  //----- Firebase Storage -----
  FirebaseStorage? _storage;
  final String _storageBucket = dotenv.env['FIREBASE_STORAGE_BUCKET'] ?? '';

  //----- File Size Limits (Instagram/Facebook standards) -----
  final int maxImageSize = 100 * 1024 * 1024; // 100MB for images
  final int maxVideoSize = 4 * 1024 * 1024 * 1024; // 4GB for videos

  //----- Loading States -----
  final _isLoading = false.obs;
  final _isCreatingPost = false.obs;
  final _isUploadingMedia = false.obs;
  final _isLoadingGallery = false.obs;

  //----- Gallery & Media States -----
  final _selectedAsset = Rx<AssetEntity?>(null);
  final _selectedAssets = <AssetEntity>[].obs;
  final _galleryAssets = <AssetEntity>[].obs;
  final _isMultiSelectMode = false.obs;
  final _mediaUrls = <String>[].obs;

  //----- Post Content States -----
  final _captionController = TextEditingController();
  final _selectedLocation = Rxn<LocationModel>();
  final _selectedTags = <String>[].obs;
  final _postVisibility = PostVisibility.PUBLIC.obs;
  final _postType = PostType.image.obs;

  //----- Settings States -----
  final _commentsEnabled = true.obs;
  final _hideLikeCount = false.obs;
  final _hideShareCount = false.obs;
  final _aiLabelEnabled = false.obs;

  //----- Error States -----
  final _captionError = RxnString();
  final _mediaError = RxnString();
  final _tagsError = RxnString();
  final _generalError = RxnString();

  //----- Form Keys -----
  final postFormKey = GlobalKey<FormState>();

  //----- Constants -----
  final int maxSelectCount = 10;
  final int maxCaptionLength = 2200;

  //----- Getters -----
  bool get isLoading => _isLoading.value;
  bool get isCreatingPost => _isCreatingPost.value;
  bool get isUploadingMedia => _isUploadingMedia.value;
  bool get isLoadingGallery => _isLoadingGallery.value;

  AssetEntity? get selectedAsset => _selectedAsset.value;
  List<AssetEntity> get selectedAssets => _selectedAssets;
  List<AssetEntity> get galleryAssets => _galleryAssets;
  bool get isMultiSelectMode => _isMultiSelectMode.value;
  List<String> get mediaUrls => _mediaUrls;

  TextEditingController get captionController => _captionController;
  LocationModel? get selectedLocation => _selectedLocation.value;
  List<String> get selectedTags => _selectedTags;
  PostVisibility get postVisibility => _postVisibility.value;
  PostType get postType => _postType.value;

  bool get commentsEnabled => _commentsEnabled.value;
  bool get hideLikeCount => _hideLikeCount.value;
  bool get hideShareCount => _hideShareCount.value;
  bool get aiLabelEnabled => _aiLabelEnabled.value;

  String? get captionError => _captionError.value;
  String? get mediaError => _mediaError.value;
  String? get tagsError => _tagsError.value;
  String? get generalError => _generalError.value;

  @override
  void onInit() {
    super.onInit();
    _initializeFirebaseStorage();
    loadGallery();
  }

  void _initializeFirebaseStorage() {
    try {
      if (_storage == null) {
        if (_storageBucket.isNotEmpty) {
          LoggerHelper.info('Using custom storage bucket: $_storageBucket');
          _storage = FirebaseStorage.instanceFor(bucket: _storageBucket);
        } else {
          LoggerHelper.info('Using default Firebase Storage bucket');
          _storage = FirebaseStorage.instance;
        }
        LoggerHelper.info('Firebase Storage initialized successfully');
      }
    } catch (e) {
      LoggerHelper.error('Failed to initialize Firebase Storage', e);
      _mediaError.value = 'Failed to initialize storage service';
    }
  }

  @override
  void onClose() {
    _captionController.dispose();
    clearPhotoCache();
    super.onClose();
  }

  //----- Gallery Management -----
  Future<void> loadGallery() async {
    try {
      _isLoadingGallery.value = true;
      _mediaError.value = null;

      final PermissionState permission =
          await PhotoManager.requestPermissionExtend();

      if (permission.isAuth) {
        final List<AssetPathEntity> albums =
            await PhotoManager.getAssetPathList(
              type: RequestType.image,
              onlyAll: true,
            );

        if (albums.isNotEmpty) {
          final List<AssetEntity> assets = await albums[0].getAssetListPaged(
            page: 0,
            size: 100,
          );
          _galleryAssets.value = assets;

          if (assets.isNotEmpty) {
            _selectedAsset.value = assets[0];
            _selectedAssets.add(assets[0]);
            _determinePostType();
          } else {
            _mediaError.value = 'No images found in gallery';
          }
        } else {
          _mediaError.value = 'No photo albums found';
        }
      } else {
        _mediaError.value =
            permission.hasAccess
                ? 'Photo library access is limited'
                : 'Photo library access denied. Please enable it in Settings.';
      }
    } catch (e) {
      _mediaError.value = 'Failed to load gallery';
      LoggerHelper.error('Error loading gallery', e);
    } finally {
      _isLoadingGallery.value = false;
    }
  }

  void toggleMultiSelectMode() {
    _isMultiSelectMode.value = !_isMultiSelectMode.value;

    if (!_isMultiSelectMode.value) {
      if (_selectedAssets.isNotEmpty) {
        _selectedAsset.value = _selectedAssets.first;
        _selectedAssets.clear();
        _selectedAssets.add(_selectedAsset.value!);
      }
    }
    _determinePostType();
  }

  void selectAsset(AssetEntity asset) {
    if (_isMultiSelectMode.value) {
      if (_selectedAssets.contains(asset)) {
        _selectedAssets.remove(asset);

        if (_selectedAsset.value == asset && _selectedAssets.isNotEmpty) {
          _selectedAsset.value = _selectedAssets.first;
        } else if (_selectedAssets.isEmpty) {
          _selectedAsset.value = null;
        }
      } else {
        if (_selectedAssets.length < maxSelectCount) {
          _selectedAssets.add(asset);
          if (_selectedAssets.length == 1) {
            _selectedAsset.value = asset;
          }
        } else {
          _mediaError.value =
              'You can select up to $maxSelectCount images only';
        }
      }
    } else {
      _selectedAsset.value = asset;
      _selectedAssets.clear();
      _selectedAssets.add(asset);
    }
    _determinePostType();
  }

  bool isAssetSelected(AssetEntity asset) {
    return _selectedAssets.contains(asset);
  }

  int getAssetSelectionIndex(AssetEntity asset) {
    return _selectedAssets.indexOf(asset) + 1;
  }

  void _determinePostType() {
    if (_selectedAssets.isEmpty) {
      _postType.value = PostType.text;
    } else if (_selectedAssets.length == 1) {
      _postType.value = PostType.image;
    } else {
      _postType.value = PostType.mixed;
    }
  }

  //----- Content Management -----
  void updateCaption(String caption) {
    _captionController.text = caption;
    _validateCaption();
  }

  void setLocation(LocationModel? location) {
    _selectedLocation.value = location;
  }

  void addTag(String tag) {
    final cleanTag = tag.trim();
    if (cleanTag.isNotEmpty && !_selectedTags.contains(cleanTag)) {
      if (_selectedTags.length < 30) {
        _selectedTags.add(cleanTag);
        _validateTags();
      } else {
        _tagsError.value = 'Cannot add more than 30 tags';
      }
    }
  }

  void removeTag(String tag) {
    _selectedTags.remove(tag);
    _validateTags();
  }

  void setVisibility(PostVisibility visibility) {
    _postVisibility.value = visibility;
  }

  //----- Settings Management -----
  void toggleComments() {
    _commentsEnabled.value = !_commentsEnabled.value;
  }

  void toggleHideLikeCount() {
    _hideLikeCount.value = !_hideLikeCount.value;
  }

  void toggleHideShareCount() {
    _hideShareCount.value = !_hideShareCount.value;
  }

  void toggleAiLabel() {
    _aiLabelEnabled.value = !_aiLabelEnabled.value;
  }

  //----- Validation -----
  void _validateCaption() {
    _captionError.value = Validator.validatePostCaption(
      _captionController.text,
    );
  }

  void _validateTags() {
    _tagsError.value = Validator.validatePostTags(_selectedTags);
  }

  void _validateMedia() {
    _mediaError.value = Validator.validateMediaUrls(_mediaUrls);
  }

  String? validateCaption(String? value) =>
      Validator.validatePostCaption(value);

  //----- Media Upload -----
  Future<List<String>> _uploadMediaFiles() async {
    if (_selectedAssets.isEmpty) return [];

    _isUploadingMedia.value = true;
    List<String> uploadedUrls = [];

    try {
      final postId = HelperFunctions.generatePostId();

      for (int i = 0; i < _selectedAssets.length; i++) {
        final AssetEntity asset = _selectedAssets[i];
        final File? file = await asset.file;

        if (file != null) {
          if (!HelperFunctions.validateFileSize(
            file,
            asset.type,
            maxImageSize: maxImageSize,
            maxVideoSize: maxVideoSize,
          )) {
            _mediaError.value = HelperFunctions.getFileSizeErrorMessage(
              asset.type,
            );
            continue;
          }

          final uploadedUrl = await _uploadSingleFile(
            file,
            postId,
            i + 1,
            asset.type,
          );
          if (uploadedUrl != null) {
            uploadedUrls.add(uploadedUrl);
          }
        }
      }

      _mediaUrls.value = uploadedUrls;
      _validateMedia();

      return uploadedUrls;
    } catch (e) {
      _mediaError.value = 'Failed to upload media files';
      LoggerHelper.error('Error uploading media files', e);
      return [];
    } finally {
      _isUploadingMedia.value = false;
    }
  }

  //----- Upload Single File -----
  Future<String?> _uploadSingleFile(
    File file,
    String postId,
    int index,
    AssetType assetType,
  ) async {
    try {
      // Get Current User ID
      final authController = AuthController.instance;
      final userId = authController.currentUser?.id;

      if (userId == null) {
        LoggerHelper.error('User ID not available for upload', null);
        return null;
      }

      // Generate File Extension And Name
      final fileExtension = HelperFunctions.getFileExtension(file.path);
      final fileName = HelperFunctions.generateFileName(
        assetType,
        index,
        fileExtension,
      );

      // Create Firebase Storage Path: posts/{userId}/{postId}/{fileName}
      final storagePath = 'posts/$userId/$postId/$fileName';

      // Create Reference
      final ref = _storage!.ref().child(storagePath);

      LoggerHelper.info('Storage bucket: ${_storage!.bucket}');
      LoggerHelper.info('Storage path: $storagePath');
      LoggerHelper.info(
        'Full storage URL: gs://${_storage!.bucket}/$storagePath',
      );

      // Set Metadata
      final metadata = SettableMetadata(
        contentType: HelperFunctions.getContentType(assetType, fileExtension),
        customMetadata: {
          'userId': userId,
          'postId': postId,
          'uploadTime': DateTime.now().toIso8601String(),
          'fileIndex': index.toString(),
        },
      );

      LoggerHelper.info('Starting upload: $storagePath');

      if (!file.existsSync()) {
        LoggerHelper.error('File does not exist: ${file.path}');
        _mediaError.value = 'File not found';
        return null;
      }

      LoggerHelper.info('File size: ${file.lengthSync()} bytes');

      // Upload File
      final uploadTask = ref.putFile(file, metadata);

      // Monitor Upload Progress (Testing Only)
      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        final progress = snapshot.bytesTransferred / snapshot.totalBytes;
        LoggerHelper.debug(
          'Upload progress: ${(progress * 100).toStringAsFixed(1)}%',
        );
      });

      // Wait For Upload Completion
      TaskSnapshot snapshot;
      try {
        snapshot = await uploadTask;
        LoggerHelper.info(
          'Upload task completed with state: ${snapshot.state}',
        );
      } catch (e) {
        LoggerHelper.error('Upload task failed: $e');
        rethrow; // This will be caught by the outer FirebaseException handler
      }

      // Check if upload was successful
      if (snapshot.state != TaskState.success) {
        LoggerHelper.error('Upload failed with state: ${snapshot.state}');
        _mediaError.value = 'Upload failed: ${snapshot.state}';
        return null;
      }

      // Get Download URL
      final downloadUrl = await snapshot.ref.getDownloadURL();

      LoggerHelper.info('Upload completed: $downloadUrl');
      return downloadUrl;
    } on FirebaseException catch (e) {
      LoggerHelper.error('Firebase Storage error: ${e.code} - ${e.message}', e);

      String userFriendlyMessage;
      switch (e.code) {
        case 'object-not-found':
          userFriendlyMessage = 'Storage bucket not configured properly';
          break;
        case 'unauthorized':
          userFriendlyMessage = 'Not authorized to upload files';
          break;
        case 'canceled':
          userFriendlyMessage = 'Upload was canceled';
          break;
        case 'unknown':
          userFriendlyMessage = 'Unknown storage error';
          break;
        default:
          userFriendlyMessage = e.message ?? 'Upload failed';
      }

      _mediaError.value = userFriendlyMessage;
      return null;
    } catch (e) {
      LoggerHelper.error('Error uploading single file', e);
      _mediaError.value = 'Upload failed: ${e.toString()}';
      return null;
    }
  }

  //----- Post Creation -----
  Future<void> createPost() async {
    if (!postFormKey.currentState!.validate()) return;

    _clearErrors();
    _isCreatingPost.value = true;

    try {
      // Validate All Fields
      _validateCaption();
      _validateTags();

      if (_captionError.value != null || _tagsError.value != null) {
        return;
      }

      // Upload Media Files If Any
      List<String> mediaUrls = [];
      if (_selectedAssets.isNotEmpty) {
        mediaUrls = await _uploadMediaFiles();
        if (mediaUrls.isEmpty && _selectedAssets.isNotEmpty) {
          _generalError.value = 'Failed to upload media files';
          return;
        }
      }

      // Create Post Data
      final response = await _postRepository.createPost(
        content: _captionController.text.trim(),
        mediaUrls: mediaUrls,
        tags: _selectedTags.isEmpty ? null : _selectedTags,
        visibility: _postVisibility.value,
        location: _selectedLocation.value?.toLocationString(),
      );

      // Handle Successful Post Creation
      final createdPost = PostModel.fromJson(response);
      _handlePostCreated(createdPost);

      // Navigate Back Or Show Success
      Get.back();
      Get.back();
    } catch (e) {
      _generalError.value = 'Failed to create post. Please try again.';
      LoggerHelper.error('Error creating post', e);
    } finally {
      _isCreatingPost.value = false;
    }
  }

  void _handlePostCreated(PostModel post) {
    // Reset Form After Creation
    _resetPostForm();

    // Save To Local Cache If Needed
    _savePostToCache(post);

    // Notify ProfileController About New Post
    try {
      if (Get.isRegistered<ProfileController>()) {
        final profileController = Get.find<ProfileController>();
        profileController.addNewPost(post);
        LoggerHelper.info('ProfileController notified of new post');
      }
    } catch (e) {
      LoggerHelper.error('Error notifying ProfileController', e);
    }

    LoggerHelper.info('Post created successfully: ${post.id}');
  }

  void _savePostToCache(PostModel post) {
    try {
      // Save Recent Posts To Local Storage For Offline Access
      List<String> recentPosts =
          _localStorage.readData<List<String>>('recent_posts') ?? [];
      recentPosts.insert(0, post.id);
      if (recentPosts.length > 50) {
        recentPosts = recentPosts.take(50).toList();
      }
      _localStorage.saveData('recent_posts', recentPosts);
    } catch (e) {
      LoggerHelper.error('Error saving post to cache', e);
    }
  }

  //----- Draft Management -----
  void saveDraft() {
    try {
      final draft = {
        'caption': _captionController.text,
        'tags': _selectedTags,
        'location': _selectedLocation.value?.toJson(),
        'visibility': _postVisibility.value.value,
        'settings': {
          'comments_enabled': _commentsEnabled.value,
          'hide_like_count': _hideLikeCount.value,
          'hide_share_count': _hideShareCount.value,
          'ai_label_enabled': _aiLabelEnabled.value,
        },
        'timestamp': DateTime.now().toIso8601String(),
      };

      _localStorage.saveData('post_draft', draft);
      LoggerHelper.info('Post draft saved');
    } catch (e) {
      LoggerHelper.error('Error saving post draft', e);
    }
  }

  void loadDraft() {
    try {
      final draft = _localStorage.readData<Map<String, dynamic>>('post_draft');
      if (draft != null) {
        _captionController.text = draft['caption'] ?? '';
        _selectedTags.value = List<String>.from(draft['tags'] ?? []);

        if (draft['location'] != null) {
          _selectedLocation.value = LocationModel.fromJson(draft['location']);
        }

        _postVisibility.value = PostVisibilityExtension.fromString(
          draft['visibility'] ?? 'PUBLIC',
        );

        final settings = draft['settings'] as Map<String, dynamic>?;
        if (settings != null) {
          _commentsEnabled.value = settings['comments_enabled'] ?? true;
          _hideLikeCount.value = settings['hide_like_count'] ?? false;
          _hideShareCount.value = settings['hide_share_count'] ?? false;
          _aiLabelEnabled.value = settings['ai_label_enabled'] ?? false;
        }

        LoggerHelper.info('Post draft loaded');
      }
    } catch (e) {
      LoggerHelper.error('Error loading post draft', e);
    }
  }

  void clearDraft() {
    try {
      _localStorage.removeData('post_draft');
      LoggerHelper.info('Post draft cleared');
    } catch (e) {
      LoggerHelper.error('Error clearing post draft', e);
    }
  }

  //----- Reset and Cleanup -----
  void _resetPostForm() {
    _captionController.clear();
    _selectedAssets.clear();
    _selectedAsset.value = null;
    _selectedLocation.value = null;
    _selectedTags.clear();
    _mediaUrls.clear();
    _postVisibility.value = PostVisibility.PUBLIC;
    _postType.value = PostType.text;
    _isMultiSelectMode.value = false;

    _commentsEnabled.value = true;
    _hideLikeCount.value = false;
    _hideShareCount.value = false;
    _aiLabelEnabled.value = false;

    _clearErrors();
  }

  void _clearErrors() {
    _captionError.value = null;
    _mediaError.value = null;
    _tagsError.value = null;
    _generalError.value = null;
  }

  void clearAllErrors() {
    _clearErrors();
  }

  //----- Utility Methods -----
  String get postPreview {
    if (_captionController.text.isNotEmpty) {
      return _captionController.text.length > 50
          ? '${_captionController.text.substring(0, 50)}...'
          : _captionController.text;
    }
    return _selectedAssets.isEmpty
        ? 'Text post'
        : 'Post with ${_selectedAssets.length} image(s)';
  }

  bool get canCreatePost {
    return _captionController.text.trim().isNotEmpty ||
        _selectedAssets.isNotEmpty;
  }

  bool get hasUnsavedChanges {
    return _captionController.text.trim().isNotEmpty ||
        _selectedAssets.isNotEmpty ||
        _selectedLocation.value != null ||
        _selectedTags.isNotEmpty;
  }
}
