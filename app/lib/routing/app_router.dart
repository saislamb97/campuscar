import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../presentation/auth/sign_in_page.dart';
import '../presentation/auth/sign_up_page.dart';
import '../presentation/home/home_page.dart';
import '../presentation/booking/my_bookings_page.dart';
import '../presentation/profile/profile_page.dart';

GoRouter buildRouter() {
  return GoRouter(
    initialLocation: '/home',
    redirect: (ctx, state) {
      final authed = FirebaseAuth.instance.currentUser != null;
      final loggingIn = state.matchedLocation == '/signin' || state.matchedLocation == '/signup';
      if (!authed && !loggingIn) return '/signin';
      if (authed && state.matchedLocation == '/signin') return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/signin', builder: (_, __) => const SignInPage()),
      GoRoute(path: '/signup', builder: (_, __) => const SignUpPage()),
      GoRoute(path: '/home', builder: (_, __) => const HomePage()),
      GoRoute(path: '/bookings', builder: (_, __) => const MyBookingsPage()),
      GoRoute(path: '/profile', builder: (_, __) => const ProfilePage()),
    ],
  );
}
