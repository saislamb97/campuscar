# ✅ FLUTTER SETUP

flutter doctor -v                # Check your full Flutter environment
flutter pub get                  # Install Flutter dependencies
flutter clean                    # Clean build artifacts
flutter run                      # Run the app on the connected device/emulator
flutter build apk --release      # Build release APK (manual installation)
flutter build appbundle --release # Build AAB for Google Play Store


# 📦 FLUTTERFIRE SETUP

dart pub global activate flutterfire_cli     # Install FlutterFire CLI
flutterfire configure --project=campuscar-prod --out=lib/firebase_options.dart
                                            # Generate Firebase config


# 🔥 FIREBASE SETUP

firebase login                   # Log in to your Firebase account
firebase projects:create campuscar-prod --display-name "CampusCar"
                                # Create Firebase project
firebase use campuscar-prod     # Set active project
firebase init                   # Initialize Firestore, Functions, Storage, etc.


# 🚀 DEPLOY TO FIREBASE

firebase deploy --only firestore:rules,storage
                                # Deploy Firestore & Storage rules
firebase deploy --only functions,firestore:indexes
                                # Deploy Cloud Functions & Firestore indexes
firebase deploy --only "functions,firestore:indexes,firestore:rules,storage"
                                # Deploy everything relevant


# 🧪 FIREBASE EMULATOR SUITE

firebase emulators:start        # Start all Firebase emulators locally
firebase emulators:start --host 0.0.0.0
                                # Start with LAN access
firebase emulators:exec "npm test"
                                # Run tests against emulators (if any)


# 🧹 PORT CLEANUP (Windows PowerShell)

Get-NetTCPConnection -LocalPort 8080,9099,5001,9199,4000,4400,4500,9150
                                # Check which ports are in use

Get-NetTCPConnection -LocalPort 8080,9099,5001,9199,4000,4400,4500,9150 |
  ForEach-Object { try { Stop-Process -Id $_.OwningProcess -Force } catch {} }
                                # Kill all emulator-bound processes

flutter devices                 # List all connected devices/emulators
flutter emulators               # List available emulators


# 🔧 NODE/FUNCTIONS SETUP

cd firebase/functions
npm install                     # Install Node dependencies for Cloud Functions


# 🧪 OTHER USEFUL DEV COMMANDS

flutter analyze                 # Lint your Dart/Flutter code
flutter test                    # Run widget/unit tests
firebase --help                 # View full Firebase CLI command list
flutterfire --help              # View FlutterFire CLI commands
