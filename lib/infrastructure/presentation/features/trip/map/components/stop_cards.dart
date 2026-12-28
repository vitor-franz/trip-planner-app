import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/surface.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/utils/date_range.dart';

/// The stops side by side. Tapping one shows it on the map, and its arrow opens
/// the form to edit it.
class TripMapStopCards extends StatelessWidget {
  /// Standard constructor.
  const TripMapStopCards({super.key});

  @override
  Widget build(BuildContext context) {
    final stops = context.watch<TripRegisterState>().stops;

    return SingleChildScrollView(
      scrollDirection: .horizontal,
      clipBehavior: .none,
      padding: const .symmetric(horizontal: 12),
      child: Row(
        spacing: 8,
        children: [
          for (final (index, stop) in stops.indexed)
            _StopCard(key: ObjectKey(stop), number: index + 1, stop: stop),
        ],
      ),
    );
  }
}

/// Card of a stop, which scrolls into view when the stop is selected.
class _StopCard extends StatefulWidget {
  const _StopCard({super.key, required this.number, required this.stop});

  final int number;
  final NewTripStop stop;

  @override
  State<_StopCard> createState() => _StopCardState();
}

class _StopCardState extends State<_StopCard> {
  var _selected = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final selected = context.watch<TripMapState>().selectedStop == widget.stop;
    if (selected && !_selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Scrollable.ensureVisible(
            context,
            alignment: 0.5,
            duration: const Duration(milliseconds: 250),
          );
        }
      });
    }

    _selected = selected;
  }

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final state = context.read<TripMapState>();
    final stop = widget.stop;

    final dates = formatDateRange(
      stop.startDate,
      stop.endDate,
      Localizations.localeOf(context).languageCode,
      showYear: false,
    );
    final nights = countNights(stop.startDate, stop.endDate);

    return SizedBox(
      width: 256,
      child: TripMapSurface(
        borderRadius: .circular(22),
        child: Semantics(
          selected: _selected,
          child: InkWell(
            onTap: () => state.selectStop(stop),
            child: Padding(
              padding: const .fromLTRB(14, 10, 4, 10),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 17,
                    backgroundColor: _selected
                        ? colorScheme.primary
                        : colorScheme.secondary,
                    foregroundColor: _selected
                        ? colorScheme.onPrimary
                        : colorScheme.onSecondary,
                    child: Text(
                      '${widget.number}',
                      textScaler: .noScaling,
                      style: const TextStyle(fontSize: 16, fontWeight: .w800),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      spacing: 2,
                      children: [
                        Text(
                          stop.place.name,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: textTheme.titleMedium,
                        ),
                        Text(
                          nights == 0
                              ? dates
                              : '$dates, ${intl.nights(nights)}',
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => state.openForm(stop: stop),
                    tooltip: intl.editItem(stop.place.name),
                    color: colorScheme.onSurfaceVariant,
                    icon: const Icon(Icons.chevron_right_rounded, size: 24),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
