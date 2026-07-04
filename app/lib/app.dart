/// Root application widget for the Varnish Flutter application.
///
/// Configures Material Design theming, localization, and routes the user to either the login screen or the home screen
/// based on Firebase Auth state.
library;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'l10n/app_localizations.dart';
import 'screens/home/home_route.dart';
import 'screens/onboarding/onboarding_route.dart';
import 'services/auth_service.dart';

part 'theme/app_theme.dart';
part 'auth_gate.dart';

/// Root application widget that configures the Flutter app.
///
/// This widget sets up theming, localization, and an auth-state gate that directs unauthenticated users to the login
/// screen and authenticated users to the home screen.
class App extends StatelessWidget {
  /// Creates the root application widget.
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Varnish',
      debugShowCheckedModeBanner: false,

      // Themes
      theme: _AppTheme.lightTheme,
      darkTheme: _AppTheme.darkTheme,
      // TODO for testing
      themeMode: ThemeMode.light,

      // Localizations
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,

      // Auth gate: show login or home based on current auth state.
      home: const _AuthGate(),
    );
  }
}
