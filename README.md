<div align="center">

# 💬 ChatApp

## 📖 About The Project

**ChatApp** is a cross-platform (Android / iOS) real-time messaging app built with **Flutter**, powered entirely by **Firebase** as its backend — handling user authentication and storing messages live through Cloud Firestore.

The goal of this project is to deliver a simple, fast, and secure chatting experience, with clean and well-organized code that's easy to understand and extend — whether you're a beginner learning Flutter and Firebase, or looking for a solid starting point for your own project.

---

## ✨ Features

- 🔐 **Sign up & Login** powered by Firebase Authentication
- 💬 **Real-time messaging** using Cloud Firestore
- 🕒 **Human-friendly timestamps** (a minute ago, an hour ago...) via the `timeago` package
- 🌐 **Extra network request support** via the `http` package
- 🔑 **Secure environment variable management** using `flutter_dotenv` (`.env` file)
- 📱 **Runs on both Android & iOS** from a single codebase
- 🧩 Clean, modular code structure that's easy to scale

---

## 🛠️ Built With

| Technology | Purpose |
|---|---|
| **Flutter** | Building the UI for Android & iOS |
| **Firebase Auth** | User sign-up, login, and account management |
| **Cloud Firestore** | Real-time database for storing chats & messages |
| **flutter_dotenv** | Protecting sensitive keys and configs |
| **timeago** | Displaying readable message timestamps |
| **http** | Handling external API requests |

---

## 🚀 Getting Started

### Prerequisites

Before running the project, make sure you have:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version `3.10` or higher)
- A code editor such as [VS Code](https://code.visualstudio.com/) or [Android Studio](https://developer.android.com/studio)
- A [Firebase](https://console.firebase.google.com/) account to create a new project
- A real device or emulator/simulator to run the app

### 1️⃣ Clone the repository

```bash
git clone https://github.com/mentae55/ChatApp.git
cd ChatApp
```

### 2️⃣ Install dependencies

```bash
flutter pub get
```

### 3️⃣ Set up Firebase

1. Create a new project on the [Firebase Console](https://console.firebase.google.com/).
2. Enable **Authentication** (e.g., Email/Password sign-in method).
3. Enable **Cloud Firestore** and start it in Test Mode for quick setup.
4. Connect the app to your Firebase project using the [FlutterFire CLI](https://firebase.google.com/docs/flutter/setup):

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

This will generate a `firebase_options.dart` file and automatically update your Android and iOS configuration.

### 4️⃣ Configure environment variables

Create a `.env` file in the project root and add any keys the app needs, for example:

```env
API_KEY=your_key_here
```

> ⚠️ **Security note:** Never share or push your `.env` file to a public repository — it contains sensitive data.

### 5️⃣ Run the app

```bash
flutter run
```

---

## 📂 Project Structure

```
ChatApp/
├── android/          # Android project configuration
├── ios/              # iOS project configuration
├── lib/              # Main app source code
├── test/             # App tests
├── firebase.json     # Firebase connection configuration
├── pubspec.yaml       # Dependencies & packages
└── .env              # Environment variables (not pushed to the repo)
```

---

## 🤝 Contributing

Contributions are always welcome! To improve this project:

1. Fork the repository
2. Create a new branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add an amazing feature'`)
4. Push the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📜 License

This project is available under the **MIT License** — feel free to use and modify it.

---

## 👤 Contact

Developed by [**mentae55**](https://github.com/mentae55)

If you like this project, don't forget to give it a ⭐ on GitHub!

</div>
