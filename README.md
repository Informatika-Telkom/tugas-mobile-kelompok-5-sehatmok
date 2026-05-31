# HadirMok App

Flutter factory attendance app with face selfie validation, employee dashboard, and admin monitoring.

## Highlights

- Employee login, dashboard, and attendance history
- Face selfie validation using ML Kit with blur and lighting checks
- Admin dashboard with summaries, charts, and daily report CSV export
- Notifications, payslips, and profile management
- Provider-based state management and a feature-first layout

## Tech Stack

- Flutter (Material 3, Google Fonts)
- Dart SDK ^3.12.0
- Firebase Auth, Firestore, Storage, Cloud Messaging
- ML Kit Face Detection, Camera
- Provider, Shared Preferences
- Charts, CSV export, local file storage

## Project Structure

- App entry and routing in [lib/main.dart](lib/main.dart)
- Theme and shared constants in [lib/core](lib/core)
- Models, repositories, and services in [lib/data](lib/data)
- Feature workspaces in [lib/features](lib/features)
- UI screens, widgets, and providers in [lib/presentation](lib/presentation)
- Shared routes, models, and constants in [lib/shared](lib/shared)

## Screens and Flows

- Splash, login, dashboard, history, notifications, profile, and payslip screens
- Admin dashboard plus admin detail screens (approvals, late arrivals, absences, salaries, shift overlap, questions, chat)
- Face selfie capture and validation flow

## Face Workspace

- Source: [lib/features/face_workspace](lib/features/face_workspace)
- Services: camera controller, ML Kit validation, and an upload stub
- Validation checks: single face, blur detection, and lighting quality
- Shared routes: [lib/shared/routes/face_workspace_routes.dart](lib/shared/routes/face_workspace_routes.dart)
- Upload placeholder: [lib/features/face_workspace/services/image_upload_service.dart](lib/features/face_workspace/services/image_upload_service.dart)

## Design and Branding

- Stitch exports and references are stored in [design](design)
- Brand colors are defined in [lib/core/constants/app_colors.dart](lib/core/constants/app_colors.dart) and reused by [lib/shared/constants/face_workspace_colors.dart](lib/shared/constants/face_workspace_colors.dart)

## Getting Started

1) Install Flutter and the Android or iOS tooling for your platform.
2) Install dependencies:

```bash
flutter pub get
```

3) Run the app:

```bash
flutter run
```

## Firebase Setup

- Android config already exists at [android/app/google-services.json](android/app/google-services.json).
- The app initializes Firebase using [lib/firebase_options.dart](lib/firebase_options.dart).
- To regenerate Firebase options with FlutterFire CLI, run:

```bash
flutterfire configure
```

- iOS setup requires adding the Firebase iOS config to the Runner target and enabling the required auth providers in the Firebase Console.

## Assets

- Images in [assets/images](assets/images) and app icons in [assets/icon](assets/icon)

## Docs

- Shared documentation link in [documents.txt](documents.txt)
