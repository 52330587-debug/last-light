# ⚡ LAST LIGHT

## The 8-Hour Survival Challenge

LAST LIGHT is an interactive Flutter mobile application that simulates a power outage and challenges users to manage limited battery energy to survive an 8-hour blackout.

## Features

- Real-time battery monitoring
- Four interactive apartment rooms
- Six controllable electrical appliances
- Dynamic power consumption calculations
- Estimated remaining battery life
- Accelerated 8-hour survival simulation
- Start, Pause, Resume and Reset controls
- Emergency power-saving mode
- Low-battery warnings
- Victory and game-over messages
- Responsive dark-themed interface

## How to Play

1. Start with a fully charged 1600 Wh battery.
2. Turn appliances on or off to manage power consumption.
3. Start the blackout simulation.
4. Activate Emergency Mode when needed.
5. Survive 8 simulated hours before the battery runs out.

Each real second represents 10 simulated minutes.

## Technologies

- Flutter
- Dart
- Android Studio
- Git
- GitHub

## Project Structure

```text
lib/
├── main.dart
├── models/
│   └── appliance.dart
├── controllers/
│   └── last_light_controller.dart
└── screens/
    └── home_screen.dart

test/
├── last_light_controller_test.dart
└── widget_test.dart
```

## Run the Application

```bash
flutter pub get
flutter run
```

## Testing

```bash
flutter test
flutter analyze
```

- All 10 automated tests passed.
- No code analysis issues found.

## Team Members

- Esraa Jebara — User interface, design and integration.
- Ali Asaad — Application logic, energy calculations and simulation testing.

## Course

CSCI410 — Mobile Application Development

## Project Objective

To promote energy awareness through an interactive and educational blackout survival experience.