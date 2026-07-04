part of '../login_card.dart';

/// Full-width filled button that initiates email/password sign-in.
///
/// Displays a loading spinner in place of the label text while the sign-in
/// request is in progress. The button is disabled during loading to prevent
/// duplicate submissions.
class _LoginButton extends StatelessWidget {
  const _LoginButton({
    required this.state,
  });

  /// Controller for checking loading state and triggering sign-in.
  final OnboardingController state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final ThemeData theme = context.theme;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: state.isLoading ? null : state.signInWithEmail,
        child: state.isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: theme.colorScheme.surface,
                ),
              )
            : Text(
                l10n.loginButton,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}
