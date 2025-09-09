# 🚗 CampusCar - Campus Car Rental Project (Flutter + Firebase)

**CampusCar** is a Firebase-backed Flutter project demonstrating how to set up a campus car rental app environment. it’s a starter setup/project showcasing integration of **Flutter, Firebase, Firestore, Functions, Messaging, and Emulator Suite**.

---

## 🗂 Project Structure

```
campuscar/
├─ app/                      # Flutter app (Android/iOS)
│  ├─ android/
│  │  └─ app/
│  │     └─ google-services.json     # Firebase config for Android (required, not committed)
│  ├─ lib/
│  │  ├─ main.dart
│  │  ├─ firebase_options.dart         # Reads from .env via flutter_dotenv
│  │  ├─ core/
│  │  │  ├─ theme.dart
│  │  │  ├─ app_sizes.dart
│  │  │  ├─ validators.dart
│  │  │  └─ firebase_emulators.dart
│  │  ├─ domain/
│  │  │  ├─ models/ (app_user.dart, car.dart, booking.dart)
│  │  │  └─ value_objects/ (timespan.dart)
│  │  ├─ data/
│  │  │  ├─ auth_repository.dart
│  │  │  ├─ booking_repository.dart
│  │  │  ├─ car_repository.dart
│  │  │  └─ storage_repository.dart
│  │  ├─ services/
│  │  │  ├─ firebase_providers.dart
│  │  │  ├─ messaging_service.dart
│  │  │  └─ functions_service.dart
│  │  ├─ application/
│  │  │  ├─ auth_controller.dart
│  │  │  ├─ booking_controller.dart
│  │  │  └─ cars_controller.dart
│  │  ├─ presentation/
│  │  │  ├─ auth/
│  │  │  ├─ home/
│  │  │  ├─ booking/
│  │  │  └─ profile/
│  │  └─ routing/app_router.dart
├─ firebase/                 # Firebase backend setup
│  ├─ .firebaserc
│  ├─ firebase.json
│  ├─ firestore.rules
│  ├─ firestore.indexes.json
│  ├─ storage.rules
│  └─ functions/
│     ├─ package.json
│     └─ index.js
├─ .env                      # Environment variables (not committed)
├─ .env.example
```

---

## ✅ Features (Setup Only)

* 🔐 **Authentication** (Email/Password via Firebase Auth)
* 🧠 **Clean Architecture** (Domain → Data → Application → Presentation)
* 📦 **State Management** using simple controller classes
* 🔥 **Firestore** for bookings, users, and cars
* ☁️ **Cloud Functions** for backend logic
* 📤 **Firebase Storage** for media uploads
* 📲 **Firebase Messaging** for push notifications
* 🧪 **Local testing** with Firebase Emulator Suite

---

## 🚀 Setup Instructions

### 1. 📱 Flutter App Setup

```bash
flutter create app
cd app
flutter pub get
```

---

### 2. 🔥 Firebase Project Setup

```bash
cd firebase
firebase login
firebase projects:create campuscar-prod --display-name "CampusCar"
firebase use campuscar-prod
firebase init   # Choose: Firestore, Functions (JS), Storage
```

---

### 3. 🔐 Firebase SDK + `.env` + Google Services Setup

#### 3.1. Install FlutterFire CLI & Generate Options

```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=campuscar-prod --out=lib/firebase_options.dart
```

---

#### 3.2. Create `.env` file in the project root

```env
ANDROID_API_KEY=your_android_api_key
ANDROID_APP_ID=your_android_app_id
ANDROID_MESSAGING_SENDER_ID=your_sender_id
ANDROID_PROJECT_ID=your_project_id
ANDROID_STORAGE_BUCKET=your_bucket_url

IOS_API_KEY=your_ios_api_key
IOS_APP_ID=your_ios_app_id
IOS_MESSAGING_SENDER_ID=your_sender_id
IOS_PROJECT_ID=your_project_id
IOS_STORAGE_BUCKET=your_bucket_url
IOS_BUNDLE_ID=com.example.app
```

---

#### 3.4. Manually Add `google-services.json` for Android

1. Open [Firebase Console](https://console.firebase.google.com/)
2. Go to **Project Settings → Your Apps**
3. Click on your **Android app**
4. Click **"Download `google-services.json`"**
5. Place the file at:

```bash
app/android/app/google-services.json
```

> ☑️ This file is **required for Android builds**.

---

## 🧪 Emulator Setup (Local Dev)

```bash
firebase emulators:start --host 0.0.0.0
```

---

## 🛜 Android Emulator HTTP Access

Ensure this is added in `android/app/src/main/AndroidManifest.xml`:

```xml
<application
  android:usesCleartextTraffic="true"
  ...>
```

---

## 📦 Deploy to Firebase

```bash
firebase deploy --only "functions,firestore:indexes,firestore:rules,storage"
```

---

## 🧪 Testing & Debugging

```bash
flutter clean
flutter pub get
flutter run
```

---

## 📋 Useful CLI Commands

```bash
flutter doctor -v          # Check Flutter environment
flutter devices            # List available emulators/devices
flutter emulators          # Manage Android emulators
firebase emulators:start   # Start Firebase emulators
```