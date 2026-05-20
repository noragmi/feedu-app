// validators.dart
class Validators {
  Validators._();

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w.-]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Invalid email address';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Password is required';
    }

    // At least 8 characters
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }

    // At least one uppercase letter
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    }

    // At least one number
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number';
    }

    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegex = RegExp(r'^[+]*[(]{0,1}[0-9]{1,4}[)]{0,1}[-s./0-9]*$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Invalid phone number';
    }
    return null;
  }

  static String? validateRequired(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    return null;
  }

  static String? validateMatchingPassword({
    required String passwordOne,
    required String passwordTwo,
  }) {
    if (passwordTwo.isEmpty) {
      return 'Confirm password is required';
    }
    if (passwordOne != passwordTwo) {
      return 'Passwords do not match';
    }
    return null;
  }

  static String? validateGithubUrl(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'GitHub link is required';
    }
    final uri = Uri.tryParse(value.trim());
    if (uri == null || !uri.host.toLowerCase().contains('github.com')) {
      return 'Must be a valid GitHub URL';
    }
    return null;
  }

  /// Validates a numeric grade between 0 and 100.
  static String? validateGrade(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a grade';
    }
    final parsed = int.tryParse(value.trim());
    if (parsed == null) return 'Enter a valid number';
    if (parsed < 0 || parsed > 100) return 'Grade must be between 0 and 100';
    return null;
  }

  

  static String? validateMinLength(String? value, int minLength) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (value.length < minLength) {
      return 'Must be at least $minLength characters';
    }
    return null;
  }

  // add limitation for the id not char and not more then 10 number dont except  the double
  static String? validateIdFormat(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (value.length < 10) {
      return 'Must be 10 numbers';
    } else if (value.length == 10) {
      final phoneRegex = RegExp(r'^\d+$');
      if (phoneRegex.hasMatch(value)) {
        return null;
      }
    }
    return null;
  }
}
