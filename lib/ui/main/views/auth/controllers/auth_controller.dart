import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/data/services/interfaces/i_auth_repository.dart';
import 'package:zuvo/data/services/interfaces/i_avatar_repository.dart';
import 'package:zuvo/data/api/models/auth_tokens.dart';
import 'package:zuvo/ui/main/views/auth/models/user_model.dart';
import 'package:zuvo/data/services/token_manager.dart';
import 'package:zuvo/utils/validators/validation.dart';
import 'package:zuvo/utils/logging/logger.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/routes/routes.dart';
import 'package:zuvo/ui/navigation/nav.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find();

  final IAuthRepository _authRepository = Get.find<IAuthRepository>();
  final TokenManager _tokenManager = Get.find<TokenManager>();

  //----- Loading States -----
  final _isLoading = false.obs;
  final _isRegistering = false.obs;
  final _isLoggingIn = false.obs;
  final _isVerifyingEmail = false.obs;
  final _isCheckingUsername = false.obs;

  //----- User State -----
  final _currentUser = Rxn<UserModel>();
  final _isAuthenticated = false.obs;
  final _authTokens = Rxn<AuthTokens>();

  //----- Form Controllers -----
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final usernameController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final verificationCodeController = TextEditingController();

  //----- Form Keys -----
  final registerFormKey = GlobalKey<FormState>();
  final loginFormKey = GlobalKey<FormState>();
  final verifyEmailFormKey = GlobalKey<FormState>();
  final createUsernameFormKey = GlobalKey<FormState>();
  final createPasswordFormKey = GlobalKey<FormState>();

  //----- Error States -----
  final _emailError = RxnString();
  final _passwordError = RxnString();
  final _usernameError = RxnString();
  final _verificationCodeError = RxnString();

  //----- Signup Flow State -----
  final _signupEmail = RxnString();
  final _signupFirstName = RxnString();
  final _signupLastName = RxnString();
  final _isUsernameAvailable = Rxn<bool>();

  //----- Getters -----
  bool get isLoading => _isLoading.value;
  bool get isRegistering => _isRegistering.value;
  bool get isLoggingIn => _isLoggingIn.value;
  bool get isVerifyingEmail => _isVerifyingEmail.value;
  bool get isCheckingUsername => _isCheckingUsername.value;
  bool get isAuthenticated => _isAuthenticated.value;
  UserModel? get currentUser => _currentUser.value;
  AuthTokens? get authTokens => _authTokens.value;
  String? get emailError => _emailError.value;
  String? get passwordError => _passwordError.value;
  String? get usernameError => _usernameError.value;
  String? get verificationCodeError => _verificationCodeError.value;
  String? get signupEmail => _signupEmail.value;
  bool? get isUsernameAvailable => _isUsernameAvailable.value;

  @override
  void onInit() {
    super.onInit();
    _checkAuthenticationStatus();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    usernameController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    verificationCodeController.dispose();
    super.onClose();
  }

  //----- Check Authentication Status -----
  void _checkAuthenticationStatus() async {
    try {
      final tokens = await _tokenManager.getTokens();
      if (tokens != null) {
        _authTokens.value = tokens;
        _isAuthenticated.value = true;
        await _getCurrentUser();
        LoggerHelper.info('Authentication status: User is authenticated');
      } else {
        _isAuthenticated.value = false;
        _authTokens.value = null;
        _currentUser.value = null;
        LoggerHelper.info('Authentication status: No valid tokens found');
      }
    } catch (e) {
      LoggerHelper.error('Error checking auth status', e);
      _isAuthenticated.value = false;
      _authTokens.value = null;
      _currentUser.value = null;
    }
  }

  //----- Get Current User -----
  Future<void> _getCurrentUser() async {
    try {
      final response = await _authRepository.getCurrentUser();
      _currentUser.value = UserModel.fromJson(response);

      _loadCurrentAvatar();
    } catch (e) {
      LoggerHelper.error('Error getting current user', e);
      _logout();
    }
  }

  //----- Load Current Avatar -----
  Future<void> _loadCurrentAvatar() async {
    try {
      final avatarRepository = Get.find<IAvatarRepository>();
      final avatars = await avatarRepository.getMyAvatars();
      final currentWearing = avatars.where((a) => a.isActive).firstOrNull;

      if (currentWearing != null) {
        HelperFunctions.saveCurrentAvatarPath(currentWearing.avatar.imageUrl);
        LoggerHelper.info(
          'Loaded current avatar: ${currentWearing.avatar.name}',
        );
      }
    } catch (e) {
      LoggerHelper.error('Error loading current avatar', e);
    }
  }

  //----- Start Email Registration -----
  Future<void> startEmailRegistration() async {
    if (!registerFormKey.currentState!.validate()) return;

    _emailError.value = null;
    _isRegistering.value = true;

    try {
      final email = emailController.text.trim();
      _signupEmail.value = email;

      await _authRepository.sendVerificationCode(email: email);

      Get.toNamed(CustomRoutes.verifyEmail);
    } catch (e) {
      _emailError.value = 'Failed to send verification code. Please try again.';
    } finally {
      _isRegistering.value = false;
    }
  }

  //----- Verify Email -----
  Future<void> verifyEmail() async {
    if (!verifyEmailFormKey.currentState!.validate()) return;

    _verificationCodeError.value = null;
    _isVerifyingEmail.value = true;

    try {
      final email = _signupEmail.value!;
      final code = verificationCodeController.text.trim();

      await _authRepository.verifyEmailCode(email: email, code: code);

      Get.toNamed(CustomRoutes.createUsername);
    } catch (e) {
      _verificationCodeError.value =
          'Invalid verification code. Please try again.';
    } finally {
      _isVerifyingEmail.value = false;
    }
  }

  //----- Resend Verification Code -----
  Future<void> resendVerificationCode() async {
    if (_signupEmail.value == null) return;

    try {
      await _authRepository.sendVerificationCode(email: _signupEmail.value!);
    } catch (e) {
      LoggerHelper.error('Error resending verification code', e);
    }
  }

  //----- Check Username Availability -----
  Future<void> checkUsernameAvailability() async {
    final username = usernameController.text.trim();
    if (username.isEmpty) {
      _isUsernameAvailable.value = null;
      return;
    }

    _usernameError.value = null;
    _isCheckingUsername.value = true;

    try {
      final response = await _authRepository.checkUsername(username: username);
      _isUsernameAvailable.value = response['available'] ?? false;

      if (!_isUsernameAvailable.value!) {
        _usernameError.value = 'Username is already taken';
      }
    } catch (e) {
      _usernameError.value = 'Error checking username availability';
    } finally {
      _isCheckingUsername.value = false;
    }
  }

  //----- Proceed To Password Creation -----
  Future<void> proceedToPasswordCreation() async {
    if (!createUsernameFormKey.currentState!.validate()) return;

    await checkUsernameAvailability();

    if (_isUsernameAvailable.value != true) return;

    Get.toNamed(CustomRoutes.createPassword);
  }

  //----- Complete Registration -----
  Future<void> completeRegistration() async {
    if (!createPasswordFormKey.currentState!.validate()) return;

    _passwordError.value = null;
    _isRegistering.value = true;

    try {
      // First, create the user account
      final signupResponse = await _authRepository.signup(
        email: _signupEmail.value!,
        username: usernameController.text.trim(),
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
      );

      LoggerHelper.info('Signup response: $signupResponse');

      final loginResponse = await _authRepository.login(
        email: _signupEmail.value!,
        password: passwordController.text,
      );

      LoggerHelper.info('Login response: $loginResponse');

      final tokens = AuthTokens.fromJson(loginResponse);
      LoggerHelper.info('Tokens parsed successfully');

      await _saveAuthTokens(tokens);
      LoggerHelper.info('Tokens saved successfully');

      await _getCurrentUser();
      LoggerHelper.info('Current user fetched successfully');

      Get.offAll(() => const NavigationMenu());
      LoggerHelper.info('Navigation completed successfully');
    } catch (e) {
      LoggerHelper.error('Registration error', e);
      _passwordError.value = 'Registration failed. Please try again.';
    } finally {
      _isRegistering.value = false;
    }
  }

  //----- Login -----
  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;

    _emailError.value = null;
    _passwordError.value = null;
    _isLoggingIn.value = true;

    try {
      final response = await _authRepository.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      final tokens = AuthTokens.fromJson(response);
      await _saveAuthTokens(tokens);

      await _getCurrentUser();

      Get.offAll(() => const NavigationMenu());
    } catch (e) {
      _passwordError.value = 'Invalid email or password. Please try again.';
    } finally {
      _isLoggingIn.value = false;
    }
  }

  //----- Logout -----
  Future<void> logout() async {
    try {
      await _authRepository.logout();
    } catch (e) {
      LoggerHelper.error('Error during logout', e);
    } finally {
      await _logout();
    }
  }

  Future<void> _logout() async {
    _currentUser.value = null;
    _authTokens.value = null;
    _isAuthenticated.value = false;

    await _clearAuthTokens();
    clearFormControllers();

    Get.offAllNamed(CustomRoutes.login);
  }

  //----- Save Auth Tokens -----
  Future<void> _saveAuthTokens(AuthTokens tokens) async {
    _authTokens.value = tokens;
    _isAuthenticated.value = true;

    await _tokenManager.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken ?? '',
    );
  }

  //----- Clear Auth Tokens -----
  Future<void> _clearAuthTokens() async {
    await _tokenManager.deleteTokens();
  }

  //----- Clear Form Controllers (public for logout) -----
  void clearFormControllers() {
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    usernameController.clear();
    firstNameController.clear();
    lastNameController.clear();
    verificationCodeController.clear();

    _emailError.value = null;
    _passwordError.value = null;
    _usernameError.value = null;
    _verificationCodeError.value = null;
    _signupEmail.value = null;
    _signupFirstName.value = null;
    _signupLastName.value = null;
    _isUsernameAvailable.value = null;
  }

  //----- Clear Errors -----
  void clearErrors() {
    _emailError.value = null;
    _passwordError.value = null;
    _usernameError.value = null;
    _verificationCodeError.value = null;
  }

  //----- Update Profile -----
  Future<void> updateProfile({
    String? username,
    String? firstName,
    String? lastName,
    String? bio,
    String? profilePictureUrl,
    bool? privateAccount,
  }) async {
    try {
      _isLoading.value = true;

      final response = await _authRepository.updateProfile(
        username: username,
        firstName: firstName,
        lastName: lastName,
        bio: bio,
        profilePictureUrl: profilePictureUrl,
        privateAccount: privateAccount,
      );

      _currentUser.value = UserModel.fromJson(response);
    } catch (e) {
      LoggerHelper.error('Error updating profile', e);
    } finally {
      _isLoading.value = false;
    }
  }

  //----- Validators -----
  String? validateEmail(String? value) => Validator.validateEmail(value);
  String? validatePassword(String? value) => Validator.validatePassword(value);
  String? validateConfirmPassword(String? value) =>
      Validator.validateConfirmPassword(value, passwordController.text);
  String? validateName(String? value) => Validator.validateName(value);
  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) return 'Username is required';
    if (value.length < 3) return 'Username must be at least 3 characters';
    if (value.length > 20) return 'Username must not exceed 20 characters';
    if (!RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(value)) {
      return 'Username can only contain letters, numbers, underscores, and hyphens';
    }
    return null;
  }

  String? validateVerificationCode(String? value) {
    if (value == null || value.isEmpty) return 'Verification code is required';
    if (value.length != 6) return 'Verification code must be 6 characters';
    return null;
  }
}
