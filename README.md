# FitFusion — Fitness & Event Hybrid App

FitFusion is a polished Flutter application that blends a fitness dashboard, wearable device support, profile management, and event discovery into a single mobile experience.

## Project Overview

FitFusion showcases a complete Flutter project structure with:
- Cross-platform mobile UI for Android and iOS
- Firebase integration for authentication, database and storage
- Local persistence via Hive and SharedPreferences
- Reactive state management using Provider
- Mock networking for offline-friendly event browsing
- Advanced UI animations, custom routing, and modern visual design

## Key Features

- **Fitness Dashboard** with daily stats, calories, goals, and motivational content
- **Event Discovery** for fitness events like marathons, webinars, and gym challenges
- **User Profile** with image upload, achievements, and personal goals
- **Authentication** using Firebase Auth plus a mock fallback mode for offline development
- **Wearable Support** with device scanning and connection use cases
- **Offline Storage** via Hive for fitness data and SharedPreferences for session handling
- **Responsive UI** with animated cards, transition effects, and clean layouts
- **Firebase Services** including Realtime Database, Cloud Storage, Authentication, and Firestore-ready structure

## Architecture

The codebase follows a clean architecture approach, separated into:
- `core/` for shared theme, routing, constants, and network utilities
- `features/` for domain-driven feature modules (auth, fitness, events, profile, wearable)
- `lib/main.dart` for app initialization, Provider wiring, and Firebase setup

## Tech Stack

- Flutter 3.11+ / Dart 3
- Provider
- Firebase Core, Auth, Database, Storage, Firestore
- Hive + Hive Flutter
- SharedPreferences
- go_router
- http, shimmer, lottie, fl_chart, cached_network_image
- google_sign_in, sign_in_with_apple, flutter_blue_plus, permission_handler

## Setup Guide

### 1. Clone the repository

```bash
git clone <your-repo-url>
cd FitFusion
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run the app

```bash
flutter run
```

### 4. Configure Firebase (optional)

To enable full Firebase functionality for auth, database, and storage:

```bash
flutterfire configure
```

Then add the generated configuration files:
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`

> If Firebase is not configured, the app can still run with fallback/mock auth behavior for development.

### 5. Add screenshot assets

Place the app screenshots in `docs/screenshots/` using names such as:
- `dashboard.png`
- `fitness.png`
- `events.png`
- `event_detail.png`
- `profile.png`

## Screenshots

docs/screenshots/` 



