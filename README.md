# Nook

Nook is a Flutter shopping app for the Mobile App Development final project. It extends the midterm app with Firebase Authentication, HTTP requests and Provider state management.

## Features

- Splash and three onboarding pages using `introduction_screen`
- Email and password registration, login and logout using Firebase Authentication
- Product grid and details fetched from DummyJSON using HTTP GET
- Loading and error states with retry buttons
- Arabic and English localization and a dark mode switch
- `ChangeNotifier` providers for authentication, products and settings

## Run locally

1. Install Flutter and run `flutter pub get`.
2. Create or select your project in [Firebase Console](https://console.firebase.google.com/).
3. Enable Email/Password under Authentication → Sign-in method.
4. Install the [Firebase CLI](https://firebase.google.com/docs/cli) and log in with `firebase login`.
5. Install FlutterFire CLI with `dart pub global activate flutterfire_cli`.
6. Run `flutterfire configure` from this project and select your Firebase project and platforms. This generates `lib/firebase_options.dart` with your project settings.
7. Run `flutter run` on your chosen device.

The checked-in Firebase options file is a placeholder. Authentication requires your own Firebase configuration. The product API needs an internet connection and no key. Product names and descriptions are returned in English by DummyJSON.

## Project structure

- `lib/models/` contains the product model and JSON parsing.
- `lib/services/` contains HTTP requests.
- `lib/providers/` contains application state and authentication actions.
- `lib/pages/` contains the screens and authentication gate.
- `lib/widgets/` contains reusable UI components.
