class Validator {
  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName Is Required.';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email Is Required.';
    }

    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegExp.hasMatch(value)) {
      return 'Invalid Email Address.';
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password Is Required.';
    }

    if (value.length < 6) {
      return 'Password Must Be At Least 6 Characters Long.';
    }

    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password Must Contain At Least One Uppercase Letter.';
    }

    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password Must Contain At Least One Number.';
    }

    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password Must Contain At Least One Special Character.';
    }

    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone Number Is Required.';
    }

    final phoneRegExp = RegExp(r'^\d{8}$');

    if (!phoneRegExp.hasMatch(value)) {
      return 'Invalid Phone Number Format (8 digits required).';
    }

    return null;
  }

  static String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Confirm Password Is Required.';
    }

    if (value != password) {
      return 'Passwords Do Not Match.';
    }

    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name Is Required.';
    }

    if (value.length < 3) {
      return 'Name Must Be At Least 3 Characters Long.';
    }

    if (value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Name Cannot Contain Special Characters.';
    }

    return null;
  }

  static String? validateAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'Address Is Required.';
    }

    if (value.length < 10) {
      return 'Address Must Be At Least 10 Characters Long.';
    }

    if (value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Address Cannot Contain Special Characters.';
    }

    if (value.length > 100) {
      return 'Address Cannot Be More Than 100 Characters Long.';
    }

    return null;
  }

  static String? validateCity(String? value) {
    if (value == null || value.isEmpty) {
      return 'City Is Required.';
    }

    if (value.length < 3) {
      return 'City Must Be At Least 3 Characters Long.';
    }

    if (value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'City Cannot Contain Special Characters.';
    }

    return null;
  }

  static String? validateState(String? value) {
    if (value == null || value.isEmpty) {
      return 'State Is Required.';
    }

    if (value.length < 3) {
      return 'State Must Be At Least 3 Characters Long.';
    }

    if (value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'State Cannot Contain Special Characters.';
    }

    if (value.length > 100) {
      return 'State Cannot Be More Than 100 Characters Long.';
    }

    return null;
  }

  static String? validateZipCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Zip Code Is Required.';
    }

    if (value.length != 5) {
      return 'Zip Code Must Be 5 Digits Long.';
    }

    if (value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Zip Code Cannot Contain Special Characters.';
    }

    return null;
  }

  static String? validateCountry(String? value) {
    if (value == null || value.isEmpty) {
      return 'Country Is Required.';
    }

    if (value.length < 3) {
      return 'Country Must Be At Least 3 Characters Long.';
    }

    if (value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Country Cannot Contain Special Characters.';
    }

    if (value.length > 100) {
      return 'Country Cannot Be More Than 100 Characters Long.';
    }

    return null;
  }

  static String? validatePostCaption(String? value) {
    if (value != null && value.length > 2200) {
      return 'Caption Cannot Be More Than 2200 Characters Long.';
    }
    return null;
  }

  static String? validatePostTags(List<String>? tags) {
    if (tags == null || tags.isEmpty) return null;
    
    if (tags.length > 30) {
      return 'Cannot Add More Than 30 Tags.';
    }
    
    for (String tag in tags) {
      if (tag.length > 100) {
        return 'Tag "$tag" Is Too Long (Max 100 Characters).';
      }
      
      if (!RegExp(r'^[a-zA-Z0-9_#]+$').hasMatch(tag)) {
        return 'Tag "$tag" Contains Invalid Characters.';
      }
    }
    
    return null;
  }

  static String? validateMediaUrls(List<String>? urls) {
    if (urls == null || urls.isEmpty) return null;
    
    if (urls.length > 10) {
      return 'Cannot Add More Than 10 Media Files.';
    }
    
    return null;
  }
}
