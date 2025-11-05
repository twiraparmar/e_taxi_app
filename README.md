# Avees

A Flutter mobile application with Firebase integration, Google Maps, and real-time features for location-based services.

## Features

- 🚗 **Vehicle Booking**: Auto and moto delivery services
- 🗺️ **Google Maps Integration**: Real-time location tracking and navigation
- 🔐 **Authentication**: Firebase Auth with Google Sign-In and phone OTP
- 💳 **Payment Options**: Cash and QR code payment support
- 📱 **Push Notifications**: Real-time notifications for booking updates
- 📍 **Location Services**: GPS tracking and geolocation features
- 💬 **Chat Support**: In-app messaging for customer support
- 📊 **Analytics**: Firebase Analytics and Crashlytics integration
- 🎨 **Modern UI**: Clean design with Manrope font family and SVG icons

## Tech Stack

- **Framework**: Flutter (Dart SDK ^3.6.0)
- **State Management**: GetX
- **Backend**: Firebase (Auth, Firestore, Crashlytics, Analytics)
- **Maps**: Google Maps Flutter
- **HTTP Client**: Dio with Retrofit
- **Local Storage**: GetStorage
- **Image Handling**: Image Picker, Crop Image, Cached Network Image
- **Notifications**: Flutter Local Notifications
- **Location**: Geolocator, Flutter Geo Hash
- **UI Components**: Custom Rating Bar, Slider Button, Flutter SVG

## Prerequisites

Before running this project, ensure you have the following installed:

- **Flutter SDK** (3.6.0 or higher) - *Current development version: 3.27.0*
- **Dart SDK** (included with Flutter) - *Current version: 3.6.0*
- **Android Studio** (for Android development)
- **Xcode** (for iOS development, macOS only)
- **CocoaPods** (for iOS dependencies)
- **Firebase CLI** (for Firebase configuration)

### Development Environment Setup

1. **Install Flutter**:
   ```bash
   # macOS (using Homebrew)
   brew install flutter
   
   # Or download from https://flutter.dev/docs/get-started/install
   ```

2. **Verify Flutter Installation**:
   ```bash
   flutter doctor
   ```

3. **Install Firebase CLI**:
   ```bash
   npm install -g firebase-tools
   ```

## Installation & Setup

### 1. Clone the Repository

```bash
git clone <repository-url>
cd avees
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Firebase Configuration

This project uses Firebase for authentication, database, and analytics. The configuration files are already included:

- **Android**: `android/app/google-services.json`
- **iOS**: `ios/Runner/GoogleService-Info.plist`
- **Dart**: `lib/firebase_options.dart`

If you need to reconfigure Firebase:

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure --project=avees-9bb5d
```

### 4. Generate Code

This project uses code generation for API models and routing:

```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### 5. Platform-Specific Setup

#### Android Setup

1. **API Keys**: Add your Google Maps API key to `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_API_KEY_HERE" />
   ```

2. **Permissions**: Required permissions are already configured in the manifest file.

#### iOS Setup

1. **API Keys**: Add your Google Maps API key to `ios/Runner/AppDelegate.swift`:
   ```swift
   GMSServices.provideAPIKey("YOUR_API_KEY_HERE")
   ```

2. **Permissions**: Update `ios/Runner/Info.plist` with location permissions (already configured).

3. **Install Pods**:
   ```bash
   cd ios
   pod install
   cd ..
   ```

## Building & Running

### Development Build

```bash
# Run on connected device/emulator
flutter run

# Run with specific flavor
flutter run --flavor dev
```

### Debug Build

```bash
# Android
flutter build apk --debug

# iOS
flutter build ios --debug
```

### Release Build

```bash
# Android APK
flutter build apk --release

# Android App Bundle (recommended for Play Store)
flutter build appbundle --release

# iOS
flutter build ios --release
```

## Project Structure

```
lib/
├── app/              # App configuration, routes, themes
├── data/             # Data models, repositories, API clients
├── gen/              # Generated code (assets, etc.)
├── strings/          # Internationalization strings
├── ui/               # UI components, screens, widgets
├── utils/            # Utility functions and helpers
├── firebase_options.dart  # Firebase configuration
└── main.dart         # App entry point

assets/
├── fonts/            # Manrope font family
├── images/           # PNG image assets
└── svgs/             # SVG vector graphics

android/              # Android-specific code
ios/                  # iOS-specific code
```

## Key Dependencies

- **get**: ^4.6.6 - State management and dependency injection
- **firebase_core**: ^3.8.1 - Firebase core functionality
- **firebase_auth**: ^5.3.4 - Authentication
- **cloud_firestore**: ^5.6.0 - NoSQL database
- **google_maps_flutter**: ^2.10.0 - Maps integration
- **geolocator**: ^13.0.2 - Location services
- **dio**: ^5.7.0 - HTTP client
- **image_picker**: ^1.1.2 - Image selection
- **flutter_local_notifications**: ^18.0.1 - Push notifications

## Development Commands

```bash
# Get dependencies
flutter pub get

# Run code generation
flutter packages pub run build_runner build

# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
flutter format .

# Clean build cache
flutter clean
```

## Firebase Services Used

- **Authentication**: Email/Password, Google Sign-In, Phone OTP
- **Firestore**: Real-time database for app data
- **Crashlytics**: Crash reporting and analytics
- **Analytics**: User behavior tracking
- **Cloud Functions**: Backend logic (if applicable)

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Troubleshooting

### Common Issues

1. **Build Issues**: Run `flutter clean` and `flutter pub get`
2. **Firebase Issues**: Ensure configuration files are properly placed
3. **iOS Build Issues**: Run `cd ios && pod install`
4. **Android Build Issues**: Check SDK versions and API keys

### Debug Commands

```bash
# Check Flutter installation
flutter doctor -v

# Check connected devices
flutter devices

# View logs
flutter logs

# Build with verbose output
flutter build apk --verbose
```

## Support

For technical support and questions, please contact the development team or create an issue in the repository.

## License

This project is proprietary and confidential. All rights reserved.
