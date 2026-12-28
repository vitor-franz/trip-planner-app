import 'package:flutter/material.dart';

/// Full-width button with the app's default style, for the main action of a
/// screen.
class DefaultButton extends StatelessWidget {
  /// Standard constructor.
  const DefaultButton({
    super.key,
    required this.callback,
    required this.text,
    this.loading = false,
  });

  /// Called when the button is pressed.
  final VoidCallback callback;

  /// Label of the button.
  final String text;

  /// When true, the button is disabled and shows a spinner instead of [text].
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FilledButton(
      onPressed: loading ? null : callback,
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        disabledBackgroundColor: colorScheme.primary,
        textStyle: Theme.of(context).textTheme.titleLarge,
        shape: RoundedRectangleBorder(borderRadius: .circular(18)),
      ),
      child: loading
          ? SizedBox.square(
              dimension: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: colorScheme.onPrimary,
              ),
            )
          : Text(text, textAlign: .center),
    );
  }
}
