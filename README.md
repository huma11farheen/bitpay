# BitPay

A Flutter application built with clean architecture, Go Router for navigation, and Riverpod for state management.

## Project Structure

```
lib/
├── core/
│   ├── constants/       # App-wide constants
│   ├── theme/          # Theme configuration
│   └── utils/          # Utility functions
├── features/           # Feature modules
├── models/            # Data models
├── router/            # Navigation configuration
├── services/          # API and external services
├── widgets/           # Reusable widgets
└── main.dart          # App entry point
```

## Features

- **State Management**: Riverpod for reactive state management
- **Routing**: Go Router for declarative navigation
- **HTTP Client**: Dio for API requests
- **Local Storage**: Shared Preferences
- **Theme**: Custom dark theme with Material 3

## Dependencies

### Core
- `flutter_riverpod`: ^2.6.1 - State management
- `go_router`: ^14.6.2 - Routing
- `dio`: ^5.7.0 - HTTP client
- `shared_preferences`: ^2.3.3 - Local storage
- `json_annotation`: ^4.9.0 - JSON serialization

### Dev Dependencies
- `build_runner`: ^2.4.13 - Code generation
- `json_serializable`: ^6.9.2 - JSON code generation

## Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart SDK

### Installation

1. Navigate to project
```bash
cd /Users/humashaikh/StudioProjects/bitpay
```

2. Get dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

## Code Generation

To generate JSON serialization code:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Architecture

This project follows a feature-first approach:

- **Features**: Each feature is self-contained with its own UI, logic, and models
- **Core**: Shared utilities, themes, and constants
- **Services**: External integrations (API, storage, etc.)
- **Router**: Centralized navigation configuration
- **Widgets**: Reusable UI components

## Theme

The app uses a custom dark theme with:
- Primary Color: Indigo (#6366F1)
- Accent Color: Emerald (#10B981)
- Background: Slate (#0F172A)

Customize colors in `lib/core/theme/app_theme.dart`
# bitpay
