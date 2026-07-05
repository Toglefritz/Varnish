import 'package:flutter/material.dart';

import '../../../extensions/build_context_extensions.dart';
import '../../../theme/insets.dart';

/// Bottom card prompting the user to create a new account.
///
/// Displays "New to Varnish?" with a subtitle and a forward chevron, styled as a tappable card. Tapping triggers
/// [onTap] to navigate to the sign-up flow.
class CreateAccountCard extends StatelessWidget {
  /// Creates the create account card.
  const CreateAccountCard({
    required this.onTap,
    super.key,
  });

  /// Callback invoked when the card is tapped.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = context.theme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12.0),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Insets.medium),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      context.l10n.loginNewToVarnish,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: Insets.xxs),
                      child: Text(
                        context.l10n.loginCreateAccountSubtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
