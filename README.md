# EcoSort App

The resident-facing mobile app for **EcoSort**, a smart waste-segregation system. It was built for the **Smart India Hackathon 2026** and is the user side of a platform that also includes IoT smart bins and admin dashboards.

The app lets a resident keep an eye on their bin, get alerts, raise queries, and earn rewards for segregating waste correctly.

## Screens

| Screen | What it does |
|---|---|
| **Login** | Resident sign-in |
| **Bin status dashboard** | Bin fill-level visualisation, status cards, recent activity, critical-alert banner and quick actions |
| **Alerts** | Alert cards plus notification settings |
| **Queries** | Submit and filter queries or complaints |
| **Insights** | Personal and community statistics, and environmental impact |
| **Incentives** | Reward points, weekly challenges, achievement badges, leaderboard and reward redemption |

## Tech stack

- [Flutter](https://flutter.dev) (Dart) with Material design
- [`provider`](https://pub.dev/packages/provider) for state management
- [`flutter_svg`](https://pub.dev/packages/flutter_svg) for vector assets
- Targets: Android, iOS, web, Windows, macOS and Linux (Flutter project scaffolding for all six)

## Project structure

```
lib/
├── main.dart
├── core/                 # shared exports
├── presentation/         # one folder per screen, each with its own widgets/
├── routes/               # named routes
├── theme/                # app theme
└── widgets/              # reusable app bar, bottom bar, tab bar, image and icon widgets
```

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.12`).

```bash
git clone https://github.com/saranshdutta/EcoSort-App.git
cd EcoSort-App
flutter pub get
flutter run            # pick a connected device or emulator
```

Run the tests with `flutter test`.

## Status

This repository contains the app UI. It does not call a live backend yet, so screens show sample data.

## License

Released under the [MIT License](LICENSE).
