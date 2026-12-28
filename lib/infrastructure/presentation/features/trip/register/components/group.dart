import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_error_text.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_text_field.dart';

/// The people of the new trip, with the fields to add another one.
class TripRegisterGroup extends StatelessWidget {
  /// Standard constructor.
  const TripRegisterGroup({super.key});

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final state = context.watch<TripRegisterState>();

    // Back to the name, to add the next person right away.
    void addPerson() {
      if (state.addPerson()) {
        state.nameNode.requestFocus();
      }
    }

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(intl.travelGroup, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 14),
        if (state.group.isNotEmpty) ...[
          _People(people: state.group, onDelete: state.removePerson),
          const SizedBox(height: 14),
        ],
        Row(
          crossAxisAlignment: .end,
          spacing: 8,
          children: [
            Expanded(
              child: DefaultTextField(
                controller: state.nameController,
                focusNode: state.nameNode,
                label: intl.name,
                hasError: state.nameMissing,
                textCapitalization: .words,
                textInputAction: .next,
              ),
            ),
            SizedBox(
              width: 84,
              child: DefaultTextField(
                controller: state.ageController,
                label: intl.age,
                hasError: state.ageMissing,
                keyboardType: .number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                textInputAction: .done,
                onSubmitted: (_) => addPerson(),
              ),
            ),
            IconButton.filled(
              onPressed: addPerson,
              tooltip: intl.addPerson,
              style: IconButton.styleFrom(
                fixedSize: const Size.square(52),
                backgroundColor: colorScheme.secondary,
                foregroundColor: colorScheme.onSecondary,
                shape: RoundedRectangleBorder(borderRadius: .circular(16)),
              ),
              icon: const Icon(Icons.add_rounded, size: 22),
            ),
          ],
        ),
        if (state.nameMissing) ...[
          const SizedBox(height: 8),
          DefaultErrorText(intl.nameRequired),
        ],
        if (state.ageMissing) ...[
          const SizedBox(height: 8),
          DefaultErrorText(intl.ageRequired),
        ],
        if (state.groupMissing) ...[
          const SizedBox(height: 8),
          DefaultErrorText(intl.groupEmpty),
        ],
      ],
    );
  }
}

/// The people already added.
class _People extends StatelessWidget {
  const _People({required this.people, required this.onDelete});

  final List<NewTripPerson> people;
  final ValueChanged<NewTripPerson> onDelete;

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const .fromLTRB(18, 6, 6, 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: .circular(20),
      ),
      child: Column(
        children: [
          for (final (index, person) in people.indexed) ...[
            if (index > 0)
              Divider(
                height: 1,
                thickness: 1,
                color: colorScheme.surfaceContainerHighest,
              ),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Row(
                children: [
                  Expanded(
                    child: Text(person.name, style: textTheme.titleMedium),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    intl.personAge(person.age),
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () => onDelete(person),
                    tooltip: intl.deleteItem(person.name),
                    color: colorScheme.onSurfaceVariant,
                    icon: const Icon(Icons.close_rounded, size: 20),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
