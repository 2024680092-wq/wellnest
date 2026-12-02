# WellNest 🌿

WellNest is a simple wellness mobile app built with Flutter. It helps users build healthier daily habits by tracking water intake and exercise, browsing health tips, and taking a moment for their mental wellbeing.

## Features

- **Home Dashboard**: personalised greeting, daily motivation quote, and a summary of water and exercise progress.
- **Exercise Tracker**: add exercise minutes (+10 / +20 min) and reset the counter, with a progress bar towards your daily goal.
- **Water Tracker**: log water intake (+250 ml / +500 ml), view progress towards your daily goal, and reset anytime.
- **Health Tips**: browse tips by category (Nutrition, Exercise, Hydration, Mental Health), search by keyword, and tap a tip to read more.
- **Mental Wellbeing**: breathing exercise, mindfulness, and positive reminder cards.
- **Profile**: set your name and adjust your daily water and exercise goals using sliders.
- **Local data storage**: your name, goals, and progress are saved on the device and still there when you reopen the app.

## Tech Stack

- **Framework**: Flutter (Dart)
- **UI**: Material 3 with a custom theme
- **Local storage**: [`shared_preferences`](https://pub.dev/packages/shared_preferences)
- **IDE**: Android Studio

## Screens

| Tab | Screen | Description |
| --- | --- | --- |
| Home | `HomeScreen` | Dashboard with daily summary |
| Tips | `HealthTipsScreen` | Searchable and filterable health tips |
| Water | `WaterTrackerScreen` | Water intake tracking |
| Mind | `MentalWellbeingScreen` | Relaxation and mindfulness content |
| Profile | `ProfileScreen` | Name and daily goal settings |

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── theme/
│   └── app_theme.dart             # Colours and global theme
├── widgets/
│   └── custom_bottom_nav.dart     # Bottom navigation bar
└── screens/
    ├── home_screen.dart
    ├── health_tips_screen.dart
    ├── water_tracker_screen.dart
    ├── mental_wellbeing_screen.dart
    └── profile_screen.dart
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Android Studio (or VS Code) with the Flutter and Dart plugins
- An Android emulator or a physical device

### Installation

1. Clone this repository:

   ```bash
   git clone https://github.com/2024680092-wq/wellness.git
   cd wellness
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app:

   ```bash
   flutter run
   ```

## Screenshots

_Add your app screenshots here._

## Future Improvements

- Daily auto-reset of water and exercise progress
- Notifications and reminders
- Weekly progress charts
- More health tips and guided mental wellbeing activities

## Author

- **Name**: Meor Muhammad Syariff Bin Meor Shaharol Nizam
- **GitHub**: [@2024680092-wq](https://github.com/2024680092-wq)
