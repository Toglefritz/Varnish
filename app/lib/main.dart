import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'app.dart';
import 'firebase_options.dart';

/// Whether the app should connect to the Firebase Emulator Suite.
///
/// Controlled at launch time via `--dart-define=USE_EMULATORS=true`. When enabled, Firebase Auth (and later Firestore,
/// Functions) will route requests to localhost instead of production.
const bool useEmulators = bool.fromEnvironment('USE_EMULATORS');

/// Application entry point that initializes Firebase and runs the Flutter app.
///
/// Firebase must be initialized before the widget tree is built so that auth state is available immediately when the
/// app renders. If [useEmulators] is true, the Firebase services are pointed at the local emulator ports.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await GoogleSignIn.instance.initialize();

  if (useEmulators) {
    await _connectToEmulators();
  }

  runApp(
    const App(),
  );
}

/// Points Firebase services at the local emulator ports.
///
/// The host is 'localhost' for iOS simulators and desktop, and '10.0.2.2' for Android emulators (which cannot reach the
/// host machine via localhost). Port values match those defined in scripts/start_emulators.dart.
Future<void> _connectToEmulators() async {
  const String emulatorHost = kIsWeb ? 'localhost' : '10.0.2.2';

  // On iOS simulator and macOS, localhost works directly.
  final String host = defaultTargetPlatform == TargetPlatform.android ? emulatorHost : 'localhost';

  await FirebaseAuth.instance.useAuthEmulator(host, 9099);

  // Uncomment these as the services are added to the project: FirebaseFirestore.instance.useFirestoreEmulator(host,
  // 8080); FirebaseFunctions.instance.useFunctionsEmulator(host, 5001);

  debugPrint('Firebase emulators connected at $host');
}
