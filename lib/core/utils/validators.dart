import 'package:afrocode_events/core/constants/app_constants.dart';

abstract final class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Enter a valid email address';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.isEmpty) return 'Phone number is required';
    final cleaned = value.replaceAll(RegExp(r'[\s-]'), '');
    final phoneRegex = RegExp(r'^(\+233|0)[2-9]\d{8}$');
    if (!phoneRegex.hasMatch(cleaned)) {
      return 'Enter a valid Ghanaian phone number';
    }
    return null;
  }

  static String? required(String? value, [String fieldName = 'This field']) {
    if (value == null || value.trim().isEmpty) return '$fieldName is required';
    return null;
  }

  static String? maxLength(String? value, int max, [String fieldName = 'This field']) {
    if (value != null && value.length > max) {
      return '$fieldName must be at most $max characters';
    }
    return null;
  }

  static String? otp(String? value) {
    if (value == null || value.isEmpty) return 'Enter the verification code';
    if (value.length != AppConstants.otpLength) {
      return 'Code must be ${AppConstants.otpLength} digits';
    }
    if (!RegExp(r'^\d+$').hasMatch(value)) return 'Code must contain only digits';
    return null;
  }

  static String? price(String? value) {
    if (value == null || value.isEmpty) return null;
    final price = double.tryParse(value);
    if (price == null) return 'Enter a valid price';
    if (price < 0) return 'Price cannot be negative';
    return null;
  }
}
