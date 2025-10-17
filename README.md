![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)
![Kotlin](https://img.shields.io/badge/Kotlin-0095D5?style=flat&logo=kotlin&logoColor=white)
![Android Studio](https://img.shields.io/badge/Android%20Studio-3DDC84?style=flat&logo=android-studio&logoColor=white)
# Stopwatch App 🕒

A simple **Stopwatch app** built with **Flutter** that allows you to track time, pause, reset, and record laps. Perfect for learning Flutter state management and Timer usage.

---

## Features

- Start, Pause, and Reset the stopwatch.
- Records time in **hours:minutes:seconds:milliseconds** format.
- Save multiple laps and view them in a list.
- Swipe to delete any lap.
- Simple and clean UI with responsive design.

---

## Screenshots

*(Add your screenshots here by replacing the links)*

![Stopwatch](https://via.placeholder.com/300x600.png?text=Stopwatch+App)

---

## How it Works

1. The app uses a **StatefulWidget** (`StopwatchHomeScreen`) to manage the timer and laps.
2. Time is tracked using four variables: `hours`, `minutes`, `seconds`, `milliseconds`.
3. **Timer.periodic** is used to update the time every **10 milliseconds**.
4. `setState()` updates the UI in real-time whenever the time changes.
5. Laps are stored in a **List** and displayed using a **ListView.builder**.

---

## Getting Started

### Prerequisites

- Flutter SDK installed ([Installation Guide](https://flutter.dev/docs/get-started/install))
- Dart
- IDE (VS Code, Android Studio, etc.)

---

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/stopwatch_app.git
```

2. Navigate to the project folder:
```bash
cd stopwatch_app
```

3. Get the dependencies:
```bash
flutter pub get
```
4. Run the app on an emulator or physical device::
```bash
flutter run
```
---
## Usage

Press Start to begin the stopwatch.

Press Pause to stop temporarily.

Press Reset to reset the timer and clear laps.

Press the Flag button to save a lap.

Swipe left or right on a lap to delete it.

---
## Code highlight:
```bash
setState(() {
        miliseconds = localMiliseconds;
        seconds = localSeconds;
        minutes = localMinutes;
        hours = localHours;
        digitMiliseconds = (miliseconds ~/ 10).toString().padLeft(2, '0');
        digitSeconds = seconds.toString().padLeft(2, '0');
        digitMinutes = minutes.toString().padLeft(2, '0');
        digitHours = hours.toString().padLeft(2, '0');
      });
```
Uses Timer? with null safety (?) to safely cancel timers when needed.

setState() ensures the UI updates automatically.

Laps are inserted at the top of the list for easy viewing.

---



## License

This project is licensed by Akshay And made with ❤️ in  India.


---
 

