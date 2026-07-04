// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Varnish';

  @override
  String get lampOff => 'OFF';

  @override
  String get lampOn => 'ON';

  @override
  String get loginBrandName => 'VARNISH';

  @override
  String get loginTagline => 'Care for what keeps\nyour home running.';

  @override
  String get loginWelcomeTitle => 'Welcome back';

  @override
  String get loginWelcomeSubtitle => 'Log in to your account.';

  @override
  String get loginEmailLabel => 'EMAIL';

  @override
  String get loginEmailHint => 'you@example.com';

  @override
  String get loginPasswordLabel => 'PASSWORD';

  @override
  String get loginPasswordHint => 'Enter your password';

  @override
  String get loginRememberMe => 'Remember me';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginButton => 'Log In';

  @override
  String get loginOrDivider => 'OR';

  @override
  String get loginGoogleButton => 'Continue with Google';

  @override
  String get loginNewToVarnish => 'New to Varnish?';

  @override
  String get loginCreateAccountSubtitle => 'Create an account to get started.';
}
