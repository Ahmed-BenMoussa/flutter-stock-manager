# 📦 Stock Manager

A mobile app to manage the stock and sales of several stores, built with **Flutter** and **Firebase**.

## ✨ Features

- **Accounts:** sign up and log in with email and password
- **Multiple stores:** manage several stores from one account
- **Team access:** invite registered users to a store and set their access level
- **Products:** add, edit, delete, search and filter by category
- **Sales:** fill a basket, confirm the bill and update stock quantities
- **History:** review each user's sales by date, day, week, month or year

## 🔐 Access levels

| Level | Role | What the user can do in the app |
| :---: | --- | --- |
| 0 | No access | No products are shown |
| 1 | Read only | Browse products |
| 2 | Read and write | Manage products and sell |
| 3 | Admin | Everything above, plus manage users and view their sales |

## 🛠️ Tech stack

| Purpose | Technology |
| --- | --- |
| User interface | Flutter (Dart) |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| State management | flutter_bloc, provider |

## 🏗️ Project structure

```
lib/
├── core/utils/       Helpers
├── data/             Models and repositories
├── logic/            BLoCs and basket state
├── presentation/     Screens, widgets and navigation
├── app.dart
└── main.dart
```

More details are in [docs/architecture.md](docs/architecture.md).

## 🚀 Getting started

### Prerequisites

- Flutter with Dart 3.8 or later
- An Android device or emulator
- A Firebase project

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
   cd YOUR_REPO
   flutter pub get
   ```

2. In the Firebase console, add an Android app with the package name `com.example.sat`.
3. Enable **Email/Password** authentication and create a **Cloud Firestore** database.
4. Download `google-services.json` and place it in `android/app/`.
5. Run the app:

   ```bash
   flutter run
   ```

Firebase is currently set up for Android only.

## 🧪 Tests

```bash
flutter test
```

## ⚠️ Security notes

This project is not ready for production data.

- Store passwords are saved as plain text and checked inside the app.
- Access levels are applied by the interface, so you need Firestore security rules to enforce them.
- Never commit `google-services.json`, keys or passwords.

## 🗺️ Roadmap

- [ ] Analytics dashboard
- [ ] Barcode scanner
- [ ] Profile screen
- [ ] Edit and delete stores from the interface
- [ ] Secure store passwords and Firestore rules
