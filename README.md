# J'Donuts – Flutter Mobile Application

A Flutter mobile application prototype for J'Donuts, featuring member registration and login, an offline-first product catalogue, product details, and an animated rewards experience.

## Features

### Authentication

- Member registration using a phone number, OTP, name, and date of birth
- Demo OTP: `123456`
- Login for registered members
- Input validation, including phone number, name, and minimum age
- Persistent login session using `flutter_secure_storage`

> Authentication is implemented with a local mock repository. No production authentication server is connected.

### Home

- Member profile, membership tier, and points
- Promotional banner carousel
- Seasonal specials, popular products, and order-again sections
- Nearby shop information
- Offline status indicator
- Pull-to-refresh interaction
- Skeleton loading states

### Product Details

- Product image and information
- Product code and price displayed in MMK
- New-product indicator
- Quantity selection with a minimum quantity of one
- Automatically updated total price
- Add-to-cart visual feedback

> Cart functionality is a UI demonstration. No order submission or checkout backend is connected.

### Rewards

- Animated points progress indicator
- Membership tier progression: Silver, Gold, and Platinum
- Eat More Earn More and Gift tabs
- Challenge progress indicators and animations
- Visual reward feedback

> Rewards and challenge interactions are demonstrations. Claiming a reward does not update member points or persist a claim.

### Localization and Appearance

- English and Myanmar language support
- Light and dark theme options

### Offline-first Data

- Bundled JSON seed data
- Local persistence using Drift (SQLite)
- Bundled image assets for offline product and banner display
- Local member, product, banner, section, shop, and rewards challenge data

## Technology Stack

| Area                     | Technology                                          |
| ------------------------ | --------------------------------------------------- |
| Framework                | Flutter                                             |
| Language                 | Dart                                                |
| State management         | flutter_bloc                                        |
| Navigation               | go_router                                           |
| Dependency injection     | get_it                                              |
| Local database           | Drift / SQLite                                      |
| Session storage          | flutter_secure_storage                              |
| Connectivity             | connectivity_plus                                   |
| Networking               | Dio                                                 |
| Localization             | Flutter gen-l10n                                    |
| Image caching dependency | cached_network_image                                |
| Testing                  | flutter_test, bloc_test, mocktail, integration_test |

## Architecture

The application uses a feature-oriented structure with separation between presentation, domain, and data responsibilities.

```text
lib/
├── app/
│   ├── localization/
│   ├── navigation/
│   ├── routes/
│   └── theme/
├── core/
│   ├── config/
│   ├── database/
│   ├── di/
│   ├── error/
│   ├── extensions/
│   ├── network/
│   ├── storage/
│   └── utils/
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── home/
│   ├── onboarding/
│   ├── product/
│   ├── rewards/
│   └── settings/
└── l10n/
```

### State Management

The application uses BLoC/Cubit to manage authentication, home data, rewards, navigation, localization, and theme state.

### Offline Data Strategy

1. Initial application data is bundled in `assets/data/seed_data.json`.
2. The database seeder inserts available seed records into the local Drift database.
3. Screens read their data from local repositories.
4. Bundled image assets allow the main product and banner content to display without an internet connection.
5. Connectivity monitoring supports offline-state feedback and refresh when connectivity returns.

## Getting Started

### Requirements

- Flutter 3.41.1
- Dart 3.11.0
- Xcode for iOS builds
- Android SDK for Android builds

### Install dependencies

```bash
flutter pub get
```

### Generate localization and database code

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
```

### Run the application

```bash
flutter run
```

## Demo Authentication

Use the following OTP during registration or login:

```text
123456
```

Registration creates a local member record. Login and session persistence are handled by the local mock repository.

## Testing

Run static analysis:

```bash
flutter analyze
```

Run unit and widget tests:

```bash
flutter test
```

Run the integration test:

```bash
flutter test integration_test/register_to_product_test.dart
```

The test suite covers authentication validation, authentication state transitions, registration and login UI behaviour, and the registration-to-product navigation flow.

## Build

### Android release APK

```bash
flutter build apk --release
```

The APK is generated at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### iOS Simulator build

Build the iOS application for the Simulator in Debug mode:

flutter build ios --simulator --debug

The Simulator application is generated under:

```text
build/ios/iphonesimulator/Runner.app
```

To package the application:

```bash
cd build/ios/iphonesimulator
zip -r JDonuts-iOS-Simulator.zip Runner.app
```

## Known Limitations

- Authentication uses a local mock implementation and demo OTP.
- No production API or remote authentication service is connected.
- Add-to-cart provides visual feedback only.
- Reward claiming does not modify member points.
- Profile and Wallet navigation destinations are placeholders.
- Shop and product information is based on bundled sample data.

## Project Notes

This project was developed as a Flutter mobile application coding assessment for J'Donuts.
