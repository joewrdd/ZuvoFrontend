import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:zuvo/data/services/interfaces/i_auth_repository.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/ui/main/views/profile/controllers/profile_controller.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class EditProfileController extends GetxController {
  static EditProfileController get instance => Get.find();

  final IAuthRepository _authRepository = Get.find<IAuthRepository>();

  // Text Controllers
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController bioController;
  late TextEditingController locationController;
  late TextEditingController websiteController;

  // State
  final Rx<bool> privateAccount = false.obs;
  final Rxn<DateTime> selectedDateOfBirth = Rxn<DateTime>();
  final RxnString profilePictureUrl = RxnString();
  final RxBool isUploadingImage = false.obs;
  final RxBool isSaving = false.obs;

  // Firebase Storage
  FirebaseStorage? _storage;
  final String _storageBucket = dotenv.env['FIREBASE_STORAGE_BUCKET'] ?? '';
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    _initializeFirebaseStorage();
    _initializeControllers();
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
    }
  }

  void _initializeControllers() {
    final user = AuthController.instance.currentUser;

    usernameController = TextEditingController(text: user?.username ?? '');
    emailController = TextEditingController(text: user?.email ?? '');
    firstNameController = TextEditingController(text: user?.firstName ?? '');
    lastNameController = TextEditingController(text: user?.lastName ?? '');
    bioController = TextEditingController(text: user?.bio ?? '');
    locationController = TextEditingController(text: user?.location ?? '');
    websiteController = TextEditingController(text: user?.website ?? '');

    privateAccount.value = user?.privateAccount ?? false;
    selectedDateOfBirth.value = user?.dateOfBirth;
    profilePictureUrl.value = user?.profilePictureUrl;
  }

  void updateDateOfBirth(DateTime? date) {
    if (date != null) {
      selectedDateOfBirth.value = date;
    }
  }

  void togglePrivateAccount(bool value) {
    privateAccount.value = value;
  }

  Future<void> pickAndUploadProfilePicture() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (pickedFile == null) {
        LoggerHelper.info('No image selected');
        return;
      }

      isUploadingImage.value = true;
      final file = File(pickedFile.path);
      final downloadUrl = await _uploadProfilePicture(file);

      if (downloadUrl != null) {
        profilePictureUrl.value = downloadUrl;
        LoggerHelper.info(
          'Profile picture uploaded successfully: $downloadUrl',
        );
        Get.snackbar(
          'Success',
          'Profile picture uploaded',
          snackPosition: SnackPosition.BOTTOM,
          duration: Duration(seconds: 2),
        );
      } else {
        Get.snackbar(
          'Error',
          'Failed to upload profile picture',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      LoggerHelper.error('Error picking/uploading profile picture', e);
      Get.snackbar(
        'Error',
        'Failed to upload profile picture',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isUploadingImage.value = false;
    }
  }

  Future<String?> _uploadProfilePicture(File file) async {
    try {
      final authController = AuthController.instance;
      final userId = authController.currentUser?.id;

      if (userId == null) {
        LoggerHelper.error('User ID not available for upload', null);
        return null;
      }

      final fileExtension = HelperFunctions.getFileExtension(file.path);
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'profile_$timestamp$fileExtension';

      final storagePath = 'profile_pictures/$userId/$fileName';

      final ref = _storage!.ref().child(storagePath);

      LoggerHelper.info('Storage bucket: ${_storage!.bucket}');
      LoggerHelper.info('Storage path: $storagePath');
      LoggerHelper.info(
        'Full storage URL: gs://${_storage!.bucket}/$storagePath',
      );

      final metadata = SettableMetadata(
        contentType: 'image/jpeg',
        customMetadata: {
          'userId': userId,
          'uploadTime': DateTime.now().toIso8601String(),
          'type': 'profile_picture',
        },
      );

      LoggerHelper.info('Starting upload: $storagePath');

      if (!file.existsSync()) {
        LoggerHelper.error('File does not exist: ${file.path}');
        return null;
      }

      LoggerHelper.info('File size: ${file.lengthSync()} bytes');

      final uploadTask = ref.putFile(file, metadata);

      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        final progress = snapshot.bytesTransferred / snapshot.totalBytes;
        LoggerHelper.debug(
          'Upload progress: ${(progress * 100).toStringAsFixed(1)}%',
        );
      });

      TaskSnapshot snapshot;
      try {
        snapshot = await uploadTask;
        LoggerHelper.info(
          'Upload task completed with state: ${snapshot.state}',
        );
      } catch (e) {
        LoggerHelper.error('Upload task failed: $e');
        rethrow;
      }

      if (snapshot.state != TaskState.success) {
        LoggerHelper.error('Upload failed with state: ${snapshot.state}');
        return null;
      }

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

      Get.snackbar(
        'Upload Error',
        userFriendlyMessage,
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    } catch (e) {
      LoggerHelper.error('Error uploading profile picture', e);
      return null;
    }
  }

  Future<void> saveProfile() async {
    try {
      isSaving.value = true;

      await _authRepository.updateProfile(
        username:
            usernameController.text.trim().isNotEmpty
                ? usernameController.text.trim()
                : null,
        firstName:
            firstNameController.text.trim().isNotEmpty
                ? firstNameController.text.trim()
                : null,
        lastName:
            lastNameController.text.trim().isNotEmpty
                ? lastNameController.text.trim()
                : null,
        bio:
            bioController.text.trim().isNotEmpty
                ? bioController.text.trim()
                : null,
        website:
            websiteController.text.trim().isNotEmpty
                ? websiteController.text.trim()
                : null,
        location:
            locationController.text.trim().isNotEmpty
                ? locationController.text.trim()
                : null,
        dateOfBirth: selectedDateOfBirth.value,
        profilePictureUrl: profilePictureUrl.value,
        privateAccount: privateAccount.value,
      );

      await ProfileController.instance.loadUserProfile();

      LoggerHelper.info('Profile updated successfully');

      Get.back();
    } catch (e) {
      LoggerHelper.error('Error updating profile', e);
      Get.snackbar(
        'Error',
        'Failed to update profile. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    emailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    bioController.dispose();
    locationController.dispose();
    websiteController.dispose();
    super.onClose();
  }
}
