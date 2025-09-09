import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // 👈 new import

import 'firebase_options.dart';
import 'routing/app_router.dart';
import 'core/theme.dart';
import 'services/messaging_service.dart';
import 'core/firebase_emulators.dart';

Future<void> _initFCM({required bool useEmulators}) async {
  if (useEmulators) return;
  await MessagingService.ensureInitialized();
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env"); // 👈 load env before Firebase

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final useEmulators = kDebugMode;
  if (useEmulators) {
    await connectToFirebaseEmulators();
  }

  await _initFCM(useEmulators: useEmulators);

  runApp(const CampusCarApp());
}

class CampusCarApp extends StatelessWidget {
  const CampusCarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'CampusCar',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      routerConfig: buildRouter(),
    );
  }
}
