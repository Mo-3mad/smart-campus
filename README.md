<div align="center">

<img src="assets/logo/campus_navigation_logo.png" alt="Smart Campus Logo" width="88" />

# Smart Campus — Navigation & Event Hub

**Cross-platform Flutter mobile application combining custom corridor-constrained A* indoor/outdoor campus routing, interactive multi-floor building & room polygons, real-time Cloud Firestore event management, and bilingual Arabic/English support.**

[![Flutter](https://img.shields.io/badge/Flutter-Dart%203.7%2B-02569B?style=for-the-badge&logo=flutter&logoColor=white)](pubspec.yaml)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore%20%7C%20FCM-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)](lib/core/services/firebase_service.dart)
[![Pathfinding](https://img.shields.io/badge/Routing-Corridor%20A*-10b981?style=for-the-badge)](lib/core/services/navigation_service.dart)
[![Localization](https://img.shields.io/badge/Languages-English%20%7C%20%D8%A7%D9%84%D8%B9%D8%B1%D8%A8%D9%8A%D8%A9-38bdf8?style=for-the-badge)](lib/core/utils/app_localization.dart)

</div>

---

## Overview

**Smart Campus** is a software-engineering mobile companion designed for university students and campus visitors to locate lecture halls, laboratories (`Lab 001`–`Lab 006`), and campus buildings across multiple floors while staying updated on lectures and campus events.

Rather than relying solely on external map tiles, the app renders an interactive vector canvas over structured JSON building/room geometry (`campus_map.json`, `locations.json`, `rooms.json`) and computes pedestrian walkways with a corridor-constrained **A\*** pathfinding service.

### Key Capabilities
- **Corridor-Constrained A\* Routing (`NavigationService`):** Computes shortest walkable campus paths using Haversine heuristics, ray-casting corridor containment checks, line-of-sight smoothing, distance metrics, and estimated walking time (`1.4 m/s`).
- **Interactive Multi-Floor Vector Map (`MapScreen`):** Rotatable `FlutterMap` canvas rendering building footprints (`Main Building` — 8 floors, `Credit Building` — 4 floors, `T1 & T2 Building` — 2 floors, `Garden` — 1 floor), searchable room polygons, floor switcher (`0`–`8`), and live GPS geofence positioning via `Geolocator`.
- **Role-Aware Event Hub (`EventController`):** Real-time upcoming/past campus events synced with Cloud Firestore (`events` collection), Firebase Storage media, 10-second live refresh notifications, and an admin panel for publishing/managing events and lectures.
- **Firebase Auth & Security:** Email/password registration with email verification, Google Sign-In, password recovery, encrypted session persistence (`flutter_secure_storage`), Firebase App Check, and FCM push/local notifications.
- **Neo Campus UI & Bilingual i18n:** Light & dark themes (`AppTheme`, defaulting to dark mode) with full `en_US` and `ar_EG` localization powered by `Cairo` and `IBM Plex Arabic` typography.

---

## Architecture Overview

```mermaid
flowchart TD
  Main["main.dart · Firebase & AppCheck Init"] --> Providers["Providers (Auth · CampusMap · Event · Settings)"]
  Providers --> Shell["HomeScreen (Map · Events · Settings)"]
  Shell --> Map["MapScreen (FlutterMap Vector Canvas · Floors 0-8)"]
  Map --> Nav["NavigationService (Corridor A* + Haversine + Line-of-Sight)"]
  Nav --> Assets["JSON Geometry (campus_map · locations · rooms)"]
  Shell --> Events["EventsScreen & AdminEventsScreen"]
  Events --> FB["FirebaseService (Auth · Firestore · Storage · FCM)"]
```

---

## Repository Structure

```text
smart_campus/
├── assets/
│   ├── data/
│   │   ├── campus_map.json              # Campus bounds, 4 buildings & floor metadata
│   │   ├── locations.json               # Searchable labs, lecture halls & POIs
│   │   └── rooms.json                   # Room-level polygon coordinates by building/floor
│   ├── fonts/                           # Cairo & IBMPlexArabic font families
│   ├── images/                          # Auth UI illustrations
│   ├── logo/campus_navigation_logo.png  # App launcher icon
│   └── campus_buildings.kml             # Initial KML stub (map renders local JSON polygons)
├── lib/
│   ├── controllers/                     # AuthController, CampusMapController, EventController, SettingsController
│   ├── core/
│   │   ├── config/firebase_config.dart  # OAuth client configuration
│   │   ├── services/                    # navigation_service.dart (A*), firebase_service.dart, notification_service.dart
│   │   ├── theme/                       # app_theme.dart, app_colors.dart
│   │   ├── utils/                       # app_localization.dart (EN/AR), validators, helpers
│   │   └── widgets/                     # floor_selector.dart, location_details_panel.dart
│   ├── models/                          # Building, Event, Location, Room, User models
│   ├── views/                           # splash, auth, home, map, events, admin, profile, settings
│   ├── widgets/                         # Reusable UI buttons & text fields
│   └── main.dart                        # App bootstrap, providers & GetX routing
└── pubspec.yaml                         # Dart ^3.7.0 dependencies & launcher icon setup
```

---

## Getting Started

### Prerequisites
- Flutter SDK (`Dart ^3.7.0`)
- Firebase project configured for Android / iOS / Web

### Setup & Run
1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Add Firebase configuration:**
   - Place your `google-services.json` inside `android/app/` (and `GoogleService-Info.plist` inside `ios/Runner/` if targeting iOS).
   - Update [`lib/firebase_options.dart`](lib/firebase_options.dart) and [`lib/core/config/firebase_config.dart`](lib/core/config/firebase_config.dart) if connecting your own Firebase project.
3. **Run the application:**
   ```bash
   flutter run
   ```

---

## Author

**Mohamed Emad Fawzy**  
GitHub: [@Mo-3mad](https://github.com/Mo-3mad) · LinkedIn: [moo-emad](https://linkedin.com/in/moo-emad)
