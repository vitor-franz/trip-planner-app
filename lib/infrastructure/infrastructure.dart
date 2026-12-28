import 'package:shared_preferences/shared_preferences.dart';
import 'package:trip_planner/modules/person/person_usecase.dart';
import 'package:trip_planner/modules/search-result/search_result_repository.dart';
import 'package:trip_planner/modules/search-result/search_result_usecase.dart';
import 'package:trip_planner/modules/settings/repository.dart';
import 'package:trip_planner/modules/settings/spec.dart';
import 'package:trip_planner/modules/settings/use_case.dart';
import 'package:trip_planner/modules/stop/stop_repository.dart';
import 'package:trip_planner/modules/stop/stop_usecase.dart';
import 'package:trip_planner/modules/trip-recomendation/trip_recomendation_repository.dart';
import 'package:trip_planner/modules/trip-recomendation/trip_recomendation_usecase.dart';
import 'package:trip_planner/modules/trip/trip_repository.dart';
import 'package:trip_planner/modules/trip/trip_usecase.dart';

/// Global instance for the trip use case.
late final TripUseCase tripUseCase;

/// Global instance for the person use case.
late final PersonUseCase personUseCase;

/// Global instance for the stop use case.
late final StopUseCase stopUseCase;

/// Global instance for the trip recomendation use case.
late final TripRecomendationUseCase tripRecomendationUseCase;

/// Global instance for the search result use case.
late final SearchResultUseCase searchResultUseCase;

/// Global instance for the settings use case.
late final SettingsUseCase settingsUseCase;

/// Creates the repositories and use cases of the app.
void initializeDependencies() {
  // Repositories
  final tripRepository = TripRepository();
  final stopRepository = StopRepository();
  final tripRecomendationRepository = TripRecomendationRepository();
  final searchResultRepository = SearchResultRepository();
  final settingsRepository = newSettingsRepository(SharedPreferencesAsync());

  // Use cases
  tripUseCase = TripUseCase(tripRepository: tripRepository);
  personUseCase = PersonUseCase();
  stopUseCase = StopUseCase(stopRepository: stopRepository);
  tripRecomendationUseCase = TripRecomendationUseCase(
    tripRecomendationRepository: tripRecomendationRepository,
  );
  searchResultUseCase = SearchResultUseCase(
    searchResultRepository: searchResultRepository,
  );
  settingsUseCase = newSettingsUseCase(settingsRepository);
}
