<div align="center">

# Euro Rens

**A vehicle rental experience built with Flutter and Firebase.**

[GitHub repository](https://github.com/WTiebebedigha22/euro_rents)

![Flutter](https://img.shields.io/badge/Flutter-Dart-02569B?style=flat-square&logo=flutter)
![Firebase](https://img.shields.io/badge/Firebase-Services-FFCA28?style=flat-square&logo=firebase)

</div>

## Overview

Euro Rens is a cross-platform vehicle-rental application focused on vehicle discovery, rental requests and booking management. The project includes a customer-facing Flutter application and administrative rental-management functionality.

## Technology

- **Flutter / Dart** for the application interface.
- **Firebase Authentication** for user identity.
- **Cloud Firestore** for application data and booking records.
- Firebase services and configuration as defined by the project.

## Getting started

### Requirements

- Flutter SDK and its bundled Dart SDK
- Android Studio or VS Code with Flutter tooling
- A configured Firebase project for the platforms you intend to run

### Install and run

```bash
git clone https://github.com/WTiebebedigha22/euro_rents.git
cd euro_rents
flutter pub get
flutter run
```

For a fresh checkout, generate platform runner files only for the platforms you need:

```bash
flutter create --platforms=android,ios,windows,macos,linux .
```

Review the existing project configuration before regenerating platform files, especially if platform-specific identifiers or signing settings have already been customised.

## Firebase setup

Connect the application to your own Firebase project and configure the platform-specific Firebase options. Do not commit service-account credentials, private keys or local environment secrets.

## Validation

```bash
flutter analyze
flutter test
```

Run available checks from the project root. If a test suite has not yet been added, Flutter may report that no tests are present.

## Development notes

- Keep booking and availability rules consistent between the UI and persisted data.
- Use server-generated timestamps for authoritative booking events.
- Validate user input and handle loading, empty and error states.
- Do not treat client-side role flags as a substitute for backend access control.

## License

See the repository's license file, if present, for applicable terms.
