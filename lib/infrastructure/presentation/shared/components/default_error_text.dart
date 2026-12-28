import 'package:flutter/material.dart';

/// Message about something the user has to fix, shown under it.
class DefaultErrorText extends StatelessWidget {
  /// Standard constructor.
  const DefaultErrorText(this.message, {super.key});

  /// What has to be fixed.
  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: Theme.of(context).colorScheme.error),
      ),
    );
  }
}
