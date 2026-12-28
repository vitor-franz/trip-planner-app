import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/place_card.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/surface.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_button.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_error_text.dart';
import 'package:trip_planner/infrastructure/presentation/shared/utils/date_range.dart';

/// Panel with the dates and experiences of a stop, new or being edited.
class TripMapStopForm extends StatelessWidget {
  /// Standard constructor.
  const TripMapStopForm({
    super.key,
    required this.onCancel,
    required this.onSave,
  });

  /// Called when the user gives up.
  final VoidCallback onCancel;

  /// Called when the user saves the stop.
  final VoidCallback onSave;

  /// Lets the user choose a day from [firstDate], opening on [initialDate].
  Future<DateTime?> _pickDate(
    BuildContext context, {
    required DateTime firstDate,
    required DateTime initialDate,
  }) async {
    return await showDatePicker(
      context: context,
      firstDate: firstDate,
      initialDate: initialDate.isBefore(firstDate) ? firstDate : initialDate,
      lastDate: DateTime(firstDate.year + 10, 12, 31),
    );
  }

  Future<void> _pickStartDate(BuildContext context) async {
    final state = context.read<TripMapState>();
    final stops = context.read<TripRegisterState>().stops;
    final today = DateUtils.dateOnly(DateTime.now());

    // A new stop usually comes after the others.
    final date = await _pickDate(
      context,
      firstDate: today,
      initialDate: state.startDate ?? stops.lastOrNull?.endDate ?? today,
    );
    if (!context.mounted || date == null) {
      return;
    }

    state.selectStartDate(date);
  }

  Future<void> _pickEndDate(BuildContext context) async {
    final state = context.read<TripMapState>();
    final firstDate = state.startDate ?? DateUtils.dateOnly(DateTime.now());

    final date = await _pickDate(
      context,
      firstDate: firstDate,
      initialDate: state.endDate ?? firstDate,
    );
    if (!context.mounted || date == null) {
      return;
    }

    state.selectEndDate(date);
  }

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final state = context.watch<TripMapState>();
    final place = state.place!;
    final overlapped = state.findOverlappingStop(
      context.watch<TripRegisterState>().stops,
    );

    return TripMapSurface(
      borderRadius: const .vertical(top: .circular(28)),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const .fromLTRB(20, 20, 20, 22),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Row(
                crossAxisAlignment: .start,
                children: [
                  Expanded(
                    child: TripMapPlaceTitle(
                      title: place.name,
                      subtitle: place.region,
                    ),
                  ),
                  IconButton(
                    onPressed: onCancel,
                    tooltip: intl.cancel,
                    color: colorScheme.onSurface,
                    icon: const Icon(Icons.close_rounded, size: 22),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                crossAxisAlignment: .start,
                spacing: 12,
                children: [
                  Expanded(
                    child: _DateField(
                      label: intl.startDate,
                      date: state.startDate,
                      hasError: state.startDateMissing || overlapped != null,
                      onTap: () => _pickStartDate(context),
                    ),
                  ),
                  Expanded(
                    child: _DateField(
                      label: intl.endDate,
                      date: state.endDate,
                      hasError: state.endDateMissing || overlapped != null,
                      onTap: () => _pickEndDate(context),
                    ),
                  ),
                ],
              ),
              if (state.startDateMissing) ...[
                const SizedBox(height: 8),
                DefaultErrorText(intl.startDateRequired),
              ],
              if (state.endDateMissing) ...[
                const SizedBox(height: 8),
                DefaultErrorText(intl.endDateRequired),
              ],
              if (overlapped != null) ...[
                const SizedBox(height: 8),
                DefaultErrorText(intl.stopsOverlap(overlapped.place.name)),
              ],
              const SizedBox(height: 18),
              Text.rich(
                TextSpan(
                  text: '${intl.experiences} ',
                  children: [
                    TextSpan(
                      text: intl.optional,
                      style: TextStyle(
                        fontWeight: .w500,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                style: textTheme.titleSmall,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  for (final experience in Experience.values)
                    _ExperienceChip(
                      label: switch (experience) {
                        .differentCulture => intl.immersionDifferentCulture,
                        .alternativeCuisines => intl.exploreAlternativeCuisines,
                        .historicalSites => intl.visitHistoricalSites,
                        .localEstablishments => intl.visitLocalEstablishments,
                        .nature => intl.contactWithNature,
                      },
                      selected: state.experiences.contains(experience),
                      onTap: () => state.toggleExperience(experience),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              DefaultButton(
                callback: onSave,
                text: state.editedStop == null
                    ? intl.addStop
                    : intl.saveChanges,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Button that shows a day and opens the calendar to choose it.
class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.date,
    required this.hasError,
    required this.onTap,
  });

  final String label;
  final DateTime? date;
  final bool hasError;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final language = Localizations.localeOf(context).languageCode;

    return MergeSemantics(
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: 8,
        children: [
          Text(label, style: textTheme.titleSmall),
          OutlinedButton(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 50),
              padding: const .symmetric(horizontal: 14),
              foregroundColor: colorScheme.onSurface,
              side: BorderSide(
                color: hasError ? colorScheme.error : colorScheme.outline,
              ),
              shape: RoundedRectangleBorder(borderRadius: .circular(16)),
              textStyle: textTheme.bodyLarge,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(switch (date) {
                    final date? => formatDate(date, language),
                    null => intl.select,
                  }),
                ),
                Icon(
                  Icons.calendar_today_outlined,
                  size: 18,
                  color: colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// An experience that can be selected together with others.
class _ExperienceChip extends StatelessWidget {
  const _ExperienceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? colorScheme.secondary : colorScheme.surfaceContainer,
        borderRadius: .circular(22),
        clipBehavior: .antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const .symmetric(horizontal: 16, vertical: 13),
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: selected
                    ? colorScheme.onSecondary
                    : colorScheme.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
