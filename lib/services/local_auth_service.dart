// Make sure shared_preferences is added in pubspec.yaml
// dependencies:
//   shared_preferences: ^2.1.1

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalAuthService {
  /// Save email & password locally
  static Future<void> saveLogin(String email, String password) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('saved_email', email);
      await prefs.setString('saved_password', password);
    } catch (e) {
      if (kDebugMode) {
        print("Error saving login: $e");
      }
    }
  }

  /// Get saved login data for autofill
  static Future<Map<String, String>> getSavedLogin() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final email = prefs.getString('saved_email') ?? '';
      final password = prefs.getString('saved_password') ?? '';
      return {"email": email, "password": password};
    } catch (e) {
      if (kDebugMode) {
        print("Error getting saved login: $e");
      }
      return {"email": "", "password": ""};
    }
  }

  /// Clear saved login
  static Future<void> clearLogin() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove('saved_email');
      await prefs.remove('saved_password');
    } catch (e) {
      if (kDebugMode) {
        print("Error clearing login: $e");
      }
    }
  }
}
