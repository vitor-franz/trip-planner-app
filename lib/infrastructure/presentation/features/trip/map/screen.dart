import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/entities/trip.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/controls.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/load_error.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/map.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/place_card.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/search_bar.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/search_results.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/stop_cards.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/components/stop_form.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/map/state.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/components/default_button.dart';

/// Screen with the map of the new trip, where the user adds and edits its
/// stops.
class TripMapScreen extends StatelessWidget {
  /// Standard constructor.
  const TripMapScreen({super.key, this.editedStop});

  /// Stop whose form is open when the screen appears.
  final NewTripStop? editedStop;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TripMapState(),
      child: _TripMapScreen(editedStop: editedStop),
    );
  }
}

class _TripMapScreen extends StatefulWidget {
  const _TripMapScreen({required this.editedStop});

  final NewTripStop? editedStop;

  @override
  State<_TripMapScreen> createState() => _TripMapScreenState();
}

class _TripMapScreenState extends State<_TripMapScreen> {
  @override
  void initState() {
    super.initState();

    // After the first frame, when the map is ready to be moved.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      _loadRoute();
      if (widget.editedStop case final stop?) {
        context.read<TripMapState>().openForm(stop: stop);
      }
    });
  }

  void _loadRoute() {
    final registerState = context.read<TripRegisterState>();
    context.read<TripMapState>().loadRoute(
      registerState.stops,
      registerState.transport,
    );
  }

  void _saveStop() {
    final state = context.read<TripMapState>();
    final registerState = context.read<TripRegisterState>();

    final stop = state.submitForm(registerState.stops);
    if (stop == null) {
      return;
    }

    registerState.saveStop(stop, replacing: state.editedStop);
    _loadRoute();
    state.showStops(registerState.stops);
  }

  Future<void> _leave() async {
    final state = context.read<TripMapState>();
    final registerState = context.read<TripRegisterState>();
    if (state.takingPicture) {
      return;
    }

    if (registerState.stops.isNotEmpty) {
      // The picture can only be taken while the map is on the screen.
      final image = await state.takePicture(registerState.stops);
      if (image != null) {
        registerState.setMapImage(image);
      }
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  void _goBack() {
    if (!context.read<TripMapState>().goBack()) {
      _leave();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TripMapState>();

    return AnnotatedRegion(
      // The map is light in both themes.
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: .dark,
      ),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) {
            _goBack();
          }
        },
        child: Scaffold(
          // The keyboard only covers the map.
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              const Positioned.fill(child: TripMapView()),
              if (state.mapFailed)
                const Positioned.fill(child: TripMapLoadError()),
              Positioned.fill(
                child: SafeArea(
                  bottom: false,
                  child: IgnorePointer(
                    ignoring: state.takingPicture,
                    child: _Overlay(
                      onBack: _goBack,
                      onSaveStop: _saveStop,
                      onFinish: _leave,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Everything that is shown over the map.
class _Overlay extends StatelessWidget {
  const _Overlay({
    required this.onBack,
    required this.onSaveStop,
    required this.onFinish,
  });

  final VoidCallback onBack;
  final VoidCallback onSaveStop;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TripMapState>();

    return Column(
      children: [
        if (!state.formOpen)
          Padding(
            padding: const .fromLTRB(16, 16, 16, 0),
            child: TripMapSearchBar(onBack: onBack),
          ),
        // The bottom goes first, and what is left is for the results.
        Expanded(
          child: Stack(
            alignment: .bottomCenter,
            children: [
              if (state.showingSearch)
                const Positioned.fill(
                  child: Align(
                    alignment: .topCenter,
                    child: Padding(
                      padding: .fromLTRB(12, 12, 12, 56),
                      child: TripMapSearchResults(),
                    ),
                  ),
                ),
              _Bottom(
                onBack: onBack,
                onSaveStop: onSaveStop,
                onFinish: onFinish,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The bottom of the screen: the buttons of the map and, under them, the next
/// step to add a stop or the stops already added.
class _Bottom extends StatelessWidget {
  const _Bottom({
    required this.onBack,
    required this.onSaveStop,
    required this.onFinish,
  });

  final VoidCallback onBack;
  final VoidCallback onSaveStop;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context);
    final state = context.watch<TripMapState>();
    final stops = context.watch<TripRegisterState>().stops;

    if (state.formOpen) {
      return Column(
        mainAxisSize: .min,
        crossAxisAlignment: .end,
        spacing: 8,
        children: [
          const Padding(
            padding: .symmetric(horizontal: 12),
            child: TripMapAttribution(),
          ),
          Flexible(
            child: TripMapStopForm(onCancel: onBack, onSave: onSaveStop),
          ),
        ],
      );
    }

    return SafeArea(
      top: false,
      minimum: const .only(bottom: 16),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: 10,
        children: [
          const Padding(
            padding: .symmetric(horizontal: 12),
            child: TripMapControls(),
          ),
          if (!state.showingSearch)
            if (state.point != null || stops.isEmpty)
              const Padding(
                padding: .symmetric(horizontal: 12),
                child: TripMapPlaceCard(),
              )
            else ...[
              const TripMapStopCards(),
              Padding(
                padding: const .symmetric(horizontal: 12),
                child: DefaultButton(
                  loading: state.takingPicture,
                  callback: onFinish,
                  text: intl.finish,
                ),
              ),
            ],
        ],
      ),
    );
  }
}
