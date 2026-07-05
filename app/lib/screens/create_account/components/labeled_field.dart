part of '../create_account_view.dart';

/// Reusable labeled text field used within the create account form.
///
/// Renders a small uppercase label above a filled TextField with an optional prefix icon and suffix widget.
class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.prefixIcon,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.suffixIcon,
    this.onSubmitted,
  });

  /// Uppercase label displayed above the field.
  final String label;

  /// Placeholder text shown inside the field when empty.
  final String hint;

  /// Text editing controller bound to the field.
  final TextEditingController controller;

  /// Icon displayed at the leading edge of the field.
  final IconData prefixIcon;

  /// Keyboard type for the field.
  final TextInputType? keyboardType;

  /// Action button shown on the software keyboard.
  final TextInputAction? textInputAction;

  /// Whether the field content is obscured.
  final bool obscureText;

  /// Optional trailing widget (typically a visibility toggle button).
  final Widget? suffixIcon;

  /// Callback invoked when the user submits the field.
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = context.theme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: Insets.xs),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            autocorrect: false,
            obscureText: obscureText,
            textInputAction: textInputAction,
            onSubmitted: onSubmitted,
            decoration: InputDecoration(
              prefixIcon: Icon(prefixIcon),
              hintText: hint,
              suffixIcon: suffixIcon,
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
