part of '../login_card.dart';

/// Row containing the "Remember me" checkbox and the "Forgot password?" link.
///
/// The checkbox state is managed by the controller. The forgot-password button is a placeholder for a future recovery
/// flow.
class _RememberForgotRow extends StatelessWidget {
  const _RememberForgotRow({
    required this.state,
  });

  /// Controller for reading and toggling the remember-me preference.
  final OnboardingController state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final ThemeData theme = context.theme;

    return Row(
      children: <Widget>[
        SizedBox(
          height: 24,
          width: 24,
          child: Checkbox(
            value: state.rememberMe,
            onChanged: (bool? value) => state.toggleRememberMe(value: value),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: Insets.xSmall),
          child: Text(
            l10n.loginRememberMe,
            style: theme.textTheme.bodySmall,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: () {
            // Forgot password flow would go here.
          },
          child: Text(
            l10n.loginForgotPassword,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ),
      ],
    );
  }
}
