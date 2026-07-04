part of '../login_card.dart';

/// Full-width outlined button that initiates Google sign-in.
///
/// Displays a styled "G" icon alongside the button label. The button is disabled while a sign-in request is already in
/// progress.
class _GoogleButton extends StatelessWidget {
  const _GoogleButton({
    required this.state,
  });

  /// Controller for checking loading state and triggering Google sign-in.
  final OnboardingController state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final ThemeData theme = context.theme;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: state.isLoading ? null : state.signInWithGoogle,
        icon: const Text(
          'G',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF4285F4),
          ),
        ),
        label: Text(
          l10n.loginGoogleButton,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurface,
          ),
        ),
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          side: BorderSide(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
          ),
        ),
      ),
    );
  }
}
