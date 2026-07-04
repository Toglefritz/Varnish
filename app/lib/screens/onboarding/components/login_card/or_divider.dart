part of '../login_card.dart';

/// Horizontal divider with centered "OR" text separating sign-in methods.
///
/// Used between the primary login button and the Google sign-in button to visually distinguish the two authentication
/// paths.
class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final ThemeData theme = context.theme;
    final Color dividerColor = theme.colorScheme.onSurface.withValues(alpha: 0.2);

    return Row(
      children: <Widget>[
        Expanded(child: Divider(color: dividerColor)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Insets.small),
          child: Text(
            l10n.loginOrDivider,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
        ),
        Expanded(child: Divider(color: dividerColor)),
      ],
    );
  }
}
