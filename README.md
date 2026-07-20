# መይሣው (Mey-saw) — Ethiopian Calendar & Tools App

A premium, modern Ethiopian Calendar application built with Flutter. መይሣው offers a complete suite of traditional calendar tools, date converters, and event schedules, styled with a sleek dark glassmorphic design.

## Features

- **Ethiopian Calendar Grid**: Interactive calendar showing both Ethiopian and Gregorian dates, along with Geez numeral representations.
- **Sinksar (Hero Feed)**: Daily rotation of historical Ethiopian figures, patriots, and saints (e.g., Alula Aba Nega) with facts and detailed history.
- **Date Converter**: Two-way conversion tool between the Ethiopian and Gregorian calendars.
- **Daily Reminders & Tasks**: Note-taking system with integrated time-based local notifications (reminders) for tasks, complete with validation to prevent past alarms.
- **Ecclesiastical Calendar (Bahire Hasab)**: Built-in calculator for calculating mobile Orthodox Christian feasts and fasts based on the traditional Bahire Hasab algorithm.
- **Holiday & Fasting Schedules**: Dynamic countdowns and logs for major Orthodox holidays, historic days, and fasting periods.

## Screenshots

<p align="center">
  <img src="assets/screenshots/screenshot1.jpg" width="30%" alt="Main Dashboard" />
  <img src="assets/screenshots/screenshot5.jpg" width="30%" alt="Add Note Dialog" />
  <img src="assets/screenshots/screenshot3.jpg" width="30%" alt="Life Analysis" />
</p>

<p align="center">
  <img src="assets/screenshots/screenshot2.jpg" width="30%" alt="Date Converter" />
  <img src="assets/screenshots/screenshot4.jpg" width="30%" alt="Holidays Sidebar" />
</p>

## Tech Stack

- **Framework**: Flutter (Dart)
- **Database**: SQLite (via `sqflite` with `sqflite_common_ffi` support for Windows Desktop)
- **State Management**: Provider
- **Date Calculations**: `abushakir` package
- **Local Notifications**: `flutter_local_notifications`

## Getting Started

### Prerequisites

Ensure you have the Flutter SDK installed and configured on your machine.

### Run on Mobile (Android / iOS)

1. Clone this repository:
   ```bash
   git clone https://github.com/TAEMZ/cale-pia.git
   cd cale-pia
   ```
2. Fetch dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```

### Run on Windows Desktop

The app supports native Windows desktop execution:

1. Build the desktop binary:
   ```bash
   flutter build windows
   ```
2. Launch the executable from:
   `build\windows\x64\runner\Release\ethiopian_calendar.exe`
