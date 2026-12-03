# Smart Campus

Flutter mobile application for university campus navigation (KML building map & routing), campus event management, and student authentication.

## Setup

1. Run `flutter pub get`.
2. Add your own Firebase configuration:
   - Place `google-services.json` under `android/app/` (and `GoogleService-Info.plist` under `ios/Runner/` for iOS).
   - Update OAuth client IDs in `lib/core/config/firebase_config.dart` and `lib/firebase_options.dart`.
3. Run `flutter run`.
