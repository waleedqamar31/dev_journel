# DEV Journal — Week 5

A Flutter internship journal application with Firebase Email/Password authentication and Cloud Firestore user profiles.

## What it does

- Creates accounts and signs users in with Firebase Authentication.
- Saves each new user's name and email in the `users` Cloud Firestore collection.
- Loads the profile from Firestore with a real-time stream, so saved values appear immediately.
- Keeps users signed in between launches and provides a sign-out action from the Profile tab.

## Firebase setup

This repository is configured for the included Android Firebase project (`android/app/google-services.json`). Before running it:

1. In the [Firebase console](https://console.firebase.google.com/), open the `dev-journel` project (or configure your own project with `flutterfire configure`).
2. In **Authentication → Sign-in method**, enable **Email/Password**.
3. In **Firestore Database**, create a database. For development, use rules that allow an authenticated user to access only their own document:

```text
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

4. For iOS, web, desktop, or a different Firebase project, run `flutterfire configure` and replace `lib/firebase_options.dart` and the platform configuration files it generates.

## Run locally

```bash
flutter pub get
flutter run
```

The included Firebase options currently support Android. Run the app on an Android emulator or device after enabling the Firebase services above.

## Project flow

1. The splash/onboarding flow sends unauthenticated users to Login.
2. Signup creates a Firebase account, writes `{ name, email }` to `users/{uid}`, then opens Profile.
3. Login verifies the email and password, then opens Profile.
4. Profile listens to `users/{uid}` and displays the name and email in real time.
