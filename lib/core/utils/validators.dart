class Validators {
  static final RegExp _emailRegExp = RegExp(
    r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$',
    caseSensitive: false,
  );

  static final RegExp _phoneRegExp = RegExp(
    r'^\+?[0-9\s\-\(\)]{7,20}$',
  );

  static bool isValidEmail(String? email) {
    if (email == null || email.isEmpty) return true; // DB allows null, validation checks if provided
    return _emailRegExp.hasMatch(email);
  }

  static bool isValidPhone(String? phone) {
    if (phone == null || phone.isEmpty) return true;
    return _phoneRegExp.hasMatch(phone);
  }

  static String? validateEmail(String? value) {
    if (value != null && value.isNotEmpty && !_emailRegExp.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value != null && value.isNotEmpty && !_phoneRegExp.hasMatch(value)) {
      return 'Enter a valid phone number (7-20 digits)';
    }
    return null;
  }
}
