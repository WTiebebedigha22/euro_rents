# Euro Rens

A premium vehicle-rental mobile application built with Flutter and Firebase. Euro Rens is designed to make discovering vehicles, managing reservations, and coordinating rentals straightforward for customers and administrators.

> **Project status:** Active development. Features and integrations may change as the product evolves.

## Product overview

Euro Rens brings the core vehicle-rental journey into one mobile experience:

- **Vehicle discovery** — browse the available fleet and review vehicle details.
- **Customer accounts** — sign in and manage a customer profile.
- **Rental bookings** — submit and review vehicle reservations.
- **Booking management** — keep reservation information organized.
- **Notifications** — support timely updates about account and booking activity.
- **Administration** — provide administrative workflows for managing rental operations.

The exact availability of each feature depends on the current application build and Firebase configuration.

## Technology

| Area | Technology |
| --- | --- |
| Mobile application | Flutter / Dart |
| Authentication | Firebase Authentication |
| Data | Cloud Firestore |
| Media | Firebase Storage |
| Notifications | Firebase Cloud Messaging |
| State and app services | Provider and shared application services |
| Supporting scripts | Node.js and Firebase Admin SDK |

## Repository structure

```text
lib/
├── core/          # Shared constants, utilities and services
├── data/          # Models, data sources and repositories
├── providers/     # Application state providers
├── presentation/  # Screens and reusable UI
└── config/        # Application and Firebase configuration
```

## Requirements

- Flutter SDK compatible with the Dart constraint in `pubspec.yaml`
- Android Studio or Xcode for native builds
- A Firebase project configured for the platforms you intend to run
- Node.js only when using the repository's Firebase Admin utility scripts

## Run locally

1. Clone the repository:

   ```bash
   git clone https://github.com/WTiebebedigha22/euro_rents.git
   cd euro_rents
   ```

2. Install Flutter dependencies:

   ```bash
   flutter pub get
   ```

3. Configure Firebase for your own development environment. Use FlutterFire CLI to generate platform configuration where appropriate. Do not commit private service-account credentials, signing keys, local SDK paths, or production secrets.

4. Start the application:

   ```bash
   flutter run
   ```

## Quality checks

Run the following before opening a pull request:

```bash
flutter analyze
flutter test
```

If you use the Firebase Admin helper scripts, install their Node dependencies separately and keep administrative credentials outside version control.

## Security and configuration

- Keep service-account JSON files and private keys out of Git.
- Use Firebase Security Rules to enforce customer/admin permissions at the data layer; hiding admin UI is not an authorization boundary.
- Restrict Firebase Storage access and validate uploaded content.
- Keep production configuration separate from local development.
- Never place privileged Firebase Admin credentials in the Flutter application.

## Contributing

1. Create a focused feature branch.
2. Keep changes scoped and preserve existing application behavior.
3. Run formatting, analysis, and tests.
4. Document any new Firebase indexes, rules, environment variables, or deployment steps.

## License

No open-source licence is currently specified. Unless a licence is added, the repository remains subject to the default copyright rules.
