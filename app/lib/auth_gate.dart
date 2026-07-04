part of 'app.dart';

/// Listens to Firebase Auth state and renders the appropriate screen.
///
/// Uses a [StreamBuilder] over [FirebaseAuth.authStateChanges] so that navigation reacts immediately when the user
/// signs in or out without requiring explicit route pushes from outside.
class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (BuildContext context, AsyncSnapshot<User?> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          return const HomeRoute();
        }

        return OnboardingRoute(authService: AuthService());
      },
    );
  }
}
