import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_storage/firebase_storage.dart';

/// Connects all Firebase SDKs to the local emulators.
/// Call this BEFORE you use any Firebase service.
Future<void> connectToFirebaseEmulators() async {
  // On Android emulator, 'localhost' is the emulator VM.
  // Use 10.0.2.2 to reach your development machine.
  final host = Platform.isAndroid ? '10.0.2.2' : 'localhost';

  FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);
  await FirebaseAuth.instance.useAuthEmulator(host, 9099);
  FirebaseFunctions.instance.useFunctionsEmulator(host, 5001);
  FirebaseStorage.instance.useStorageEmulator(host, 9199);

  // Optional: make sure Firestore uses no SSL (emulator) and no persistence if you want clean tests.
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true, // set false if you want a clean slate on restart
    sslEnabled: false,
  );
}
