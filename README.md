# HadirMok App

Flutter factory attendance app built with a feature-first, clean-architecture layout.

## Stack

- Flutter 3.29+
- Firebase Auth
- Firestore
- Firebase Storage
- Firebase Cloud Messaging
- Google Maps
- Geolocator
- ML Kit Face Detection
- Provider state management

## Design Reference

The UI implementation follows the exported Stitch assets in [design/](design/), with Deep Navy and Safety Orange as the primary brand colors.

## Workspace Ownership

- Person 1: Authentication + Firebase
- Person 2: GPS + Attendance
- Person 3: Face Detection
- Person 4: Admin + UI

## Person 3 Slice

The face workspace lives under [lib/features/face_workspace](lib/features/face_workspace) and contains:

- [selfie_camera_screen.dart](lib/features/face_workspace/screens/selfie_camera_screen.dart)
- [face_success_screen.dart](lib/features/face_workspace/screens/face_success_screen.dart)
- [face_failed_screen.dart](lib/features/face_workspace/screens/face_failed_screen.dart)
- [camera_service.dart](lib/features/face_workspace/services/camera_service.dart)
- [face_detector_service.dart](lib/features/face_workspace/services/face_detector_service.dart)
- [image_upload_service.dart](lib/features/face_workspace/services/image_upload_service.dart)

Shared face-workspace contracts are in [lib/shared](lib/shared), including routes, colors, and validation models.

## Notes

- The app shell registers the face workspace routes so the screens can be opened directly.
- The dashboard Clock In button opens the face selfie camera route first, then the face workspace handles validation and upload.
- TODO comments mark the integration points that belong to Person 2's attendance flow.

## Firebase Setup (Quick Start)

This project already includes Android Firebase configuration. Follow these steps to complete platform setup and local development.

1) Install FlutterFire CLI (once per machine):

```bash
dart pub global activate flutterfire_cli
```

2) Login to Firebase (each developer uses their own account that has access to the project):

```bash
firebase login
```

3) Generate or update `lib/firebase_options.dart` for platforms you need (interactive):

```bash
flutterfire configure --project=hadirmok-app-a622c --out=lib/firebase_options.dart --platforms=android,ios
```

4) Android: `android/app/google-services.json` is already present.

5) iOS: Register an iOS app in the Firebase Console (bundle id must match `ios/Runner.xcodeproj`), then download `GoogleService-Info.plist` and add it to `ios/Runner/`.

6) Add required SHA keys to the Firebase Console for Google Sign-In or phone auth (Android debug/release keys).

7) Never commit service account keys or CI tokens; store them in your CI provider's secrets.

If you want, I can attempt to run `flutterfire configure` from this environment — it may require an interactive login. If that fails I will show exact manual steps to finish configuration.
