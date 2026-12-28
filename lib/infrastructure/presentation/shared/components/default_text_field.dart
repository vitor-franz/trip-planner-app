import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Text field with the app's default style: a label over an outlined input.
class DefaultTextField extends StatelessWidget {
  /// Standard constructor.
  const DefaultTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hasError = false,
    this.focusNode,
    this.keyboardType,
    this.textCapitalization = .none,
    this.inputFormatters,
    this.textInputAction,
    this.onSubmitted,
  });

  /// Controller of the field's text, owned by the screen state.
  final TextEditingController controller;

  /// Label shown above the field.
  final String label;

  /// When true, the border has the error color. The message is shown by the
  /// screen, with a `DefaultErrorText`.
  final bool hasError;

  /// Focus node of the field, owned by the screen state.
  final FocusNode? focusNode;

  /// Keyboard shown for the field.
  final TextInputType? keyboardType;

  /// Which letters the keyboard capitalizes.
  final TextCapitalization textCapitalization;

  /// Restrictions on what can be typed.
  final List<TextInputFormatter>? inputFormatters;

  /// Keyboard action button (e.g. [TextInputAction.next] moves to the next field).
  final TextInputAction? textInputAction;

  /// Called when the user presses the keyboard action button.
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: .circular(16),
      borderSide: BorderSide(color: color, width: width),
    );

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        ExcludeSemantics(child: Text(label, style: textTheme.titleSmall)),
        const SizedBox(height: 8),
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            inputFormatters: inputFormatters,
            textInputAction: textInputAction,
            onSubmitted: onSubmitted,
            style: textTheme.bodyLarge,
            decoration: InputDecoration(
              constraints: const BoxConstraints(minHeight: 52),
              contentPadding: const .symmetric(horizontal: 16, vertical: 16),
              isDense: true,
              enabledBorder: border(
                hasError ? colorScheme.error : colorScheme.outline,
                1,
              ),
              focusedBorder: border(
                hasError ? colorScheme.error : colorScheme.onSurface,
                1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
