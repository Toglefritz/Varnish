import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../theme/insets.dart';

/// Bottom card prompting the user to create a new account.
///
/// Displays "New to Varnish?" with a subtitle and a forward chevron, styled as a tappable card. Currently a visual
/// placeholder for the sign-up flow.
class CreateAccountCard extends StatelessWidget {
  /// Creates the create account card.
  const CreateAccountCard({
    required this.theme,
    required this.l10n,
    super.key,
  });

  /// Theme data for styling.
  final ThemeData theme;

  /// Localization instance for display strings.
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12.0),
        onTap: () {
          // Account creation flow would go here.
        },
        child: Padding(
          padding: const EdgeInsets.all(Insets.small),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.loginNewToVarnish,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: Insets.xxSmall),
                      child: Text(
                        l10n.loginCreateAccountSubtitle,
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
