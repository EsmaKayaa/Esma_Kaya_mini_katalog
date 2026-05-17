# Esma Katalog - Mini E-Commerce App 🌸

A professional, airy, and modern mini e-commerce catalog application built with Flutter during the Software Engineering internship training.

## ✨ Features
- **Dynamic Product List:** Developed using `GridView.builder` and a structured `Urun` data model architecture mapping the WANTAPI data format.
- **WANTAPI Mock Data Integration:** Displays real-world mock data including iPhones, MacBooks, iPads, and accessories.
- **Advanced Navigation & Details:** Smooth transitions to a detailed product info screen using route management and `Hero` animations.
- **Real-time Search Filter:** Live client-side product filtering via a dynamic search bar tracking every keystroke.
- **Fully Functional Cart System:** Active state management using `StatefulWidget` and `setState` that supports adding items, removing items, calculating the dynamic total price, and monitoring empty/full cart states.

## 🛠️ Technologies & Architectures
- **Framework:** Flutter SDK (Sürüm: 3.x)
- **Language:** Dart SDK
- **UI Design:** Material 3 Adaptive Components
- **State Management:** Ephemeral State (StatefulWidget / setState)

## 🚀 Running the Project Locally
1. Clone this repository to your local machine.
2. Open the project root directory in your terminal.
3. Run `flutter pub get` to fetch and install all dependencies.
4. Connect an emulator or a physical test device and run `flutter run` to launch the app.