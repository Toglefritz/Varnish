import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../theme/insets.dart';
import 'components/branding_header.dart';
import 'components/create_account_card.dart';
import 'components/login_card.dart';
import 'login_controller.dart';

/// Presents the login screen UI.
///
/// The layout is a scrollable column with the Varnish branding at the top, a card containing the email/password form,
/// and a bottom card linking to account creation.
class LoginView extends StatelessWidget {
  /// Creates the login view with the required controller.
  const LoginView(this.state, {super.key});

  /// Controller instance for accessing form state and triggering actions.
  final LoginController state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Insets.medium,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top: Insets.large),
                        child: BrandingHeader(l10n: l10n),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: Insets.large),
                        child: LoginCard(
                          state: state,
                          theme: theme,
                          l10n: l10n,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: Insets.small,
                          bottom: Insets.large,
                        ),
                        child: CreateAccountCard(theme: theme, l10n: l10n),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
