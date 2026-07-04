import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../theme/insets.dart';

/// Displays the Varnish logo and tagline at the top of the login screen.
///
/// Renders a house icon with a decorative star accent, the "VARNISH" wordmark, and the app tagline centered in a
/// column.
class BrandingHeader extends StatelessWidget {
  /// Creates the branding header.
  const BrandingHeader({required this.l10n, super.key});

  /// Localization instance for resolving display strings.
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      children: <Widget>[
        SizedBox(
          height: 72,
          width: 72,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Icon(
                Icons.home,
                size: 64,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              Positioned(
                top: -4,
                right: -4,
                child: Icon(
                  Icons.star,
                  size: 20,
                  color: Colors.amber.shade700,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: Insets.small),
          child: Text(
            l10n.loginBrandName,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: 4.0,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: Insets.xSmall),
          child: Text(
            l10n.loginTagline,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ),
      ],
    );
  }
}
