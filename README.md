# Taghyeer App

## Overview

Taghyeer is a Flutter application built using the GetX state management solution, providing users with a seamless and responsive experience. The app is designed to manage themes, language preferences, and various user functionalities.

This README will guide you through setting up and running the project locally, as well as explaining the structure of the codebase.

---

## Prerequisites

Before you can run the project, ensure you have the following installed:

- **Flutter version 3.35.6


### Flutter Version
Ensure that you are using Flutter version **3.35.6** or higher. You can check the installed version with:




flutter --version

If you need to upgrade your Flutter version, you can use:

flutter upgrade
Getting Started
1. Clone the Repository

Clone the repository to your local machine:

git clone https://github.com/your-username/taghyeer.git
cd taghyeer
2. Install Dependencies

Ensure that you have the required dependencies for the project by running:

flutter pub get

This will install all the necessary packages defined in the pubspec.yaml file.

3. Run the Project

To run the app on your connected device or emulator, use the following command:

flutter run

This will launch the app, and it should run without issues if everything is set up correctly.

Codebase Structure

This is a high-level overview of how the codebase is structured:

lib/
├── app/
│   ├── controllers/           # Contains controllers for state management
│   │   └── settings_controller.dart   # Manages settings-related actions
│   ├── routes/                # Holds the routing logic
│   │   └── app_pages.dart     # Handles route definitions and navigation
│   ├── services/              # Contains services like authentication, settings, etc.
│   │   └── settings_service.dart  # Manages app theme, locale, and persistent settings
│   │   └── auth_service.dart  # Handles user authentication
│   ├── translations/          # Contains translation logic for multiple languages
│   │   └── translation_service.dart # Handles locale and translations
│   ├── widgets/               # Common widgets used across the app
│   └── common/                # Contains common assets, colors, and other resources
│       └── color.dart         # Defines custom color themes for the app
└── main.dart                  # Main entry point of the app
Key Components

app/controllers/:

settings_controller.dart: Manages settings-related operations such as theme toggling and user logout. It interacts with the SettingsService.

app/routes/:

app_pages.dart: Defines all the routes in the app. It uses GetX for routing and navigation.

app/services/:

settings_service.dart: Handles theme and locale persistence using GetStorage. It contains methods to switch themes and update the language.

auth_service.dart: Handles user authentication, including managing the current user session.

app/translations/:

translation_service.dart: Manages the translation of the app to different languages and supports dynamic locale changes.

app/widgets/:

Common reusable widgets that can be used throughout the app to avoid code duplication.

app/common/:

color.dart: Contains custom color definitions used across the app.

main.dart: This is the entry point of the app where all services and controllers are initialized. It also contains the GetMaterialApp widget which sets up the app's theme, locale, and initial route.

Features

Theme Management: Users can toggle between light and dark themes. The theme preference is saved in GetStorage and persists across app restarts.

Locale Management: The app supports multiple languages. The selected language is saved and persists across app restarts.

Authentication: User login and logout functionality is handled using the AuthService.

Persistent Settings: Theme and locale preferences are stored locally using GetStorage.

Contributing

Fork the repository.

Create your feature branch (git checkout -b feature-name).

Commit your changes (git commit -am 'Add new feature').

Push to the branch (git push origin feature-name).

Create a new Pull Request.