part of '../login_card.dart';

/// Renders the email input section within the login card.
///
/// Displays a label above a filled text field with a mail icon prefix. The field is configured for email address input
/// with autocorrect disabled.
class _EmailField extends StatelessWidget {
  const _EmailField({
    required this.state,
  });

  /// Controller for accessing the email text editing controller.
  final OnboardingController state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final ThemeData theme = context.theme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.loginEmailLabel,
          style: theme.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: Insets.xSmall),
          child: TextField(
            controller: state.emailController,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.mail_outline),
              hintText: l10n.loginEmailHint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: theme.colorScheme.onSurface.withValues(alpha: 0.05),
            ),
          ),
        ),
      ],
    );
  }
}
