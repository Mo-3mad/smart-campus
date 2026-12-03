import 'package:flutter/foundation.dart';

/// Firebase configuration settings for different environments
class FirebaseConfig {
  /// Web client ID from Firebase console
  /// Used for Google Sign-In
  static const String webClientId = 'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com';
  
  /// Android client ID from Firebase console
  static const String androidClientId = 'YOUR_ANDROID_CLIENT_ID.apps.googleusercontent.com';
  
  /// Server client ID from Firebase console
  static const String serverClientId = 'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com';
  
  /// Returns the appropriate client ID for the current platform
  static String get clientId {
    if (kIsWeb) {
      return webClientId;
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      return androidClientId;
    } else {
      return webClientId; // Fallback for other platforms
    }
  }
  
  /// Debug mode for additional logging
  static bool debugMode = true;
} 