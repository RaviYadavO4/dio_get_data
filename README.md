# 🌐 Dio GET Data — Flutter REST API Integration

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://docs.flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/guides)
[![Dio](https://img.shields.io/badge/Dio-API%20Client-00BFA5?style=for-the-badge)](https://pub.dev/packages/dio)

A clean, cross-platform **Flutter REST API Networking** project demonstrating how to fetch, parse, and display remote JSON data using the **Dio** HTTP client package across Android, iOS, Web, and Desktop.

---

## ✨ Key Features

- **⚡ Dio HTTP `GET` Requests:** Clean asynchronous API calls with timeout and response handling.
- **📦 JSON Data Parsing:** Maps raw REST API responses into structured Dart models/lists.
- **🔄 Loading & Error States:** Displays progress indicators while fetching data and graceful error handling on network failures.
- **🎨 Clean Material List UI:** Renders fetched API items in a responsive, scrollable Material Design interface.
- **🌍 Cross-Platform Ready:** Runs across **Android, iOS, Web, Windows, macOS, and Linux**.

---

## 🛠 Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **HTTP Client:** `dio`
- **UI Toolkit:** Material Design Widgets

---

## 📂 Project Structure

```text
dio_get_data/
├── android/ / ios/ / web/ / windows/ / macos/ / linux/ # Platform-specific folders
├── lib/                      # Main Dart application source code
│   └── main.dart             # App entry point, Dio API call & UI rendering
├── test/                     # Unit & widget tests
├── pubspec.yaml              # Project dependencies (dio, flutter)
└── README.md                 # Project documentation
```

---

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/RaviYadavO4/dio_get_data.git
   ```

2. **Navigate to the project directory:**
   ```bash
   cd dio_get_data
   ```

3. **Install dependencies:**
   ```bash
   flutter pub get
   ```

4. **Run the application:**
   ```bash
   flutter run
   ```

---

## 👨‍💻 Author

**Ravi Yadav**
- GitHub: [@RaviYadavO4](https://github.com/RaviYadavO4)

---

<p align="center">
  Built with ❤️ using <b>Flutter & Dio</b>
</p>
