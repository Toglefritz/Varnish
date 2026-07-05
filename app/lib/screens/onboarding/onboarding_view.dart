import 'package:flutter/material.dart';

import '../../extensions/build_context_extensions.dart';
import '../../theme/insets.dart';
import 'components/branding_header.dart';
import 'components/create_account_card.dart';
import 'components/login_card.dart';
import 'onboarding_controller.dart';

/// Presents the login screen UI.
///
/// The layout is a scrollable column with the Varnish branding at the top, a card containing the email/password form,
/// and a bottom card linking to account creation.
class OnboardingView extends StatelessWidget {
  /// Creates the login view with the required controller.
  const OnboardingView(this.state, {super.key});

  /// Controller instance for accessing form state and triggering actions.
  final OnboardingController state;

  @override
  Widget build(BuildContext context) {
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
                  padding: const EdgeInsets.symmetric(horizontal: Insets.small),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                          top: Insets.small,
                        ),
                        child: BrandingHeader(l10n: context.l10n),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: Insets.small),
                        child: LoginCard(state: state),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: Insets.xs, bottom: Insets.medium),
                        child: CreateAccountCard(
                          onTap: state.navigateToCreateAccount,
                        ),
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
