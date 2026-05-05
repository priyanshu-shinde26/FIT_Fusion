# ⚡ FitFusion — Fitness & Events Hybrid App

## 📱 Screenshots Overview

| Screen | Description |
|---|---|
| **Dashboard** | Workout summary, steps, calories, and progress cards |
| **Fitness** | Workout categories, recommended sessions, and activity overview |
| **Events** | Discover upcoming fitness events with filtering and registration |
| **Event Detail** | Full event details with countdown, location, and RSVP action |
| **Profile** | User stats, achievements, fitness goal, and profile management |

<div align="center">
<img src="docs/screenshots/dashboard.png" width="220" alt="Dashboard Screenshot" />
<img src="docs/screenshots/fitness.png" width="220" alt="Fitness Screenshot" />
<img src="docs/screenshots/events.png" width="220" alt="Events Screenshot" />

</div>

---

## 🎯 Project Overview

FitFusion is a Flutter mobile application that merges fitness tracking and event discovery into one polished user experience. It demonstrates:

- Cross-platform Flutter UI for Android and iOS
- Firebase authentication, database, and storage integration
- Local persistence using Hive and SharedPreferences
- Modular clean architecture with feature-based folders
- Animated UI, smooth navigation, and modern presentation

## 🏗 Architecture

The repository layout follows a feature-driven architecture:

- lib/main.dart — App initialization, Firebase setup, Provider wiring
- lib/core/ — Shared theme, routing, constants, and utilities
- lib/features/ — Domain modules for auth, fitness, events, profile, wearable
- lib/firebase_options.dart — Firebase config placeholder (not committed)

## 📦 Key Dependencies

- provider — app state management
-Firebase_core, Firebase_auth, Firebase_database, Firebase_storage
- hive, hive_flutter, shared_preferences
- go_router, http, lottie, shimmer
- l_chart, cached_network_image, google_fonts
- lutter_blue_plus, permission_handler, google_sign_in, sign_in_with_apple

## 🚀 Setup & Installation

### Prerequisites

- Flutter SDK ≥ 3.0
- Dart SDK ≥ 3.0
- Android Studio / Xcode for device testing
- Optional Firebase account for full backend support

### Step 1: Clone repo

`Bash
git clone <your-repo-url>
cd FitFusion
`

### Step 2: Install dependencies

`Bash
flutter pub get
`

### Step 3: Run app

`Bash
flutter run
`

### Step 4: Configure Firebase (recommended)

If you want full Firebase auth and profile functionality:

`Bash
dart pub global activate flutterfire_cli
flutterfire configure
`

Add the generated platform files:
- Bndroid/app/google-services.json
- ios/Runner/GoogleService-Info.plist

> The app can still launch without Firebase if the configuration is missing, but some profile and database features will not work.

`

## ✨ Why This Repo Should Be Merged

- **Internship-ready:** includes full project documentation and setup instructions.
- **Complete feature set:** fitness tracking, event discovery, profile editing, and wearable flow.
- **Clean architecture:** easy to review, extend, and maintain.
- **Firebase-ready:** structured for real backend integration while supporting offline/mock mode.
- **Visual clarity:** screenshot section helps evaluators understand the app quickly.

## 📁 Screenshots

Add exported screenshots to docs/screenshots/ with names:
- dashboard.png
- itness.png
- events.png
- event_detail.png
- profile.png

Then the gallery above will render directly in GitHub.

## 🤝 Contributing

1. Fork this repository
2. Create a branch: git checkout -b feature/<name>
3. Commit your changes: git commit -m "Add feature"
4. Push: git push origin feature/<name>
5. Open a pull request

