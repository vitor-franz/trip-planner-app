import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/components/group.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/components/stops.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/components/transport_options.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_button.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_error_text.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_text_field.dart';
import 'package:trip_planner/infrastructure/presentation/shared/layout/shell_state.dart';
import 'package:trip_planner/infrastructure/presentation/trip/trip_state.dart';

/// Screen where the user creates a trip: title, transport, stops and group.
class TripRegisterScreen extends StatefulWidget {
  /// Standard constructor.
  const TripRegisterScreen({super.key});

  @override
  State<TripRegisterScreen> createState() => _TripRegisterScreenState();
}

class _TripRegisterScreenState extends State<TripRegisterScreen> {
  // Where to scroll when something is missing.
  final _titleKey = GlobalKey();
  final _stopsKey = GlobalKey();
  final _groupKey = GlobalKey();

  Future<void> _submit() async {
    final intl = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final state = context.read<TripRegisterState>();
    final tripProvider = context.read<TripProvider>();
    final shellState = context.read<ShellState>();

    FocusScope.of(context).unfocus();

    if (!state.validate(tripProvider.stops)) {
      final missing = switch (state) {
        _ when state.titleMissing => _titleKey,
        _ when tripProvider.stops.isEmpty => _stopsKey,
        _ => _groupKey,
      };
      await Scrollable.ensureVisible(
        missing.currentContext!,
        duration: const Duration(milliseconds: 250),
        alignment: 0.1,
      );
      return;
    }

    final saved = await state.register(tripProvider.stops);
    if (!saved) {
      messenger.showSnackBar(SnackBar(content: Text(intl.tripNotSaved)));
      return;
    }

    // Even if the user already left the screen, the form must be left empty.
    tripProvider.stops = [];
    messenger.showSnackBar(
      SnackBar(content: Text(intl.tripCreatedSuccessfully)),
    );

    if (mounted) {
      shellState.index = 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final state = context.watch<TripRegisterState>();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const .fromLTRB(20, 26, 20, 18),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Text(intl.newTrip, style: textTheme.headlineMedium),
            const SizedBox(height: 28),
            DefaultTextField(
              key: _titleKey,
              controller: state.titleController,
              label: intl.tripTitle,
              hasError: state.titleMissing,
              textCapitalization: .sentences,
              textInputAction: .done,
            ),
            if (state.titleMissing) ...[
              const SizedBox(height: 8),
              DefaultErrorText(intl.tripTitleRequired),
            ],
            const SizedBox(height: 28),
            const TripRegisterTransportOptions(),
            const SizedBox(height: 28),
            TripRegisterStops(key: _stopsKey),
            const SizedBox(height: 28),
            TripRegisterGroup(key: _groupKey),
            const SizedBox(height: 28),
            DefaultButton(
              loading: state.loading,
              callback: _submit,
              text: intl.registerTrip,
            ),
          ],
        ),
      ),
    );
  }
}
