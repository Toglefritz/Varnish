/// Presents the account creation form.
library;

import 'package:flutter/material.dart';

import '../../extensions/build_context_extensions.dart';
import '../../theme/insets.dart';
import 'create_account_controller.dart';

part 'components/labeled_field.dart';

/// Presents the account creation form.
///
/// The layout is a scrollable column with a back button, a heading card containing email, password, and confirm
/// password fields, and a submit button.
class CreateAccountView extends StatelessWidget {
  /// Creates the create account view with the required controller.
  const CreateAccountView(this.state, {super.key});

  /// Controller instance for accessing form state and triggering actions.
  final CreateAccountController state;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = context.theme;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.createAccountTitle),
      ),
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
                    horizontal: Insets.small,
                  ),
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top: Insets.small),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(Insets.medium),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  context.l10n.createAccountHeading,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: Insets.xxs,
                                  ),
                                  child: Text(
                                    context.l10n.createAccountSubheading,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                                    ),
                                  ),
                                ),
                                if (state.errorMessage != null)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: Insets.small,
                                    ),
                                    child: Text(
                                      state.errorMessage!,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: theme.colorScheme.error,
                                      ),
                                    ),
                                  ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: Insets.medium,
                                  ),
                                  child: _LabeledField(
                                    label: context.l10n.createAccountEmailLabel,
                                    hint: context.l10n.loginEmailHint,
                                    controller: state.emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    prefixIcon: Icons.mail_outline,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: Insets.small,
                                  ),
                                  child: _LabeledField(
                                    label: context.l10n.createAccountPasswordLabel,
                                    hint: context.l10n.createAccountPasswordHint,
                                    controller: state.passwordController,
                                    obscureText: state.obscurePassword,
                                    textInputAction: TextInputAction.next,
                                    prefixIcon: Icons.lock_outline,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        state.obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                      ),
                                      onPressed: state.togglePasswordVisibility,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: Insets.small,
                                  ),
                                  child: _LabeledField(
                                    label: context.l10n.createAccountConfirmPasswordLabel,
                                    hint: context.l10n.createAccountConfirmPasswordHint,
                                    controller: state.confirmPasswordController,
                                    obscureText: state.obscureConfirmPassword,
                                    textInputAction: TextInputAction.done,
                                    prefixIcon: Icons.lock_outline,
                                    onSubmitted: (_) => state.createAccount(),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        state.obscureConfirmPassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                      ),
                                      onPressed: state.toggleConfirmPasswordVisibility,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: Insets.large,
                                  ),
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 52,
                                    child: FilledButton(
                                      onPressed: state.isLoading ? null : state.createAccount,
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
                                              context.l10n.createAccountButton,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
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
