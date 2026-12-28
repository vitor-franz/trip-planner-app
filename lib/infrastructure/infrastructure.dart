import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trip_planner/infrastructure/database/database.dart';
import 'package:trip_planner/modules/place/repository.dart';
import 'package:trip_planner/modules/place/spec.dart';
import 'package:trip_planner/modules/place/use_case.dart';
import 'package:trip_planner/modules/search-result/search_result_repository.dart';
import 'package:trip_planner/modules/search-result/search_result_usecase.dart';
import 'package:trip_planner/modules/settings/repository.dart';
import 'package:trip_planner/modules/settings/spec.dart';
import 'package:trip_planner/modules/settings/use_case.dart';
import 'package:trip_planner/modules/trip-recomendation/trip_recomendation_repository.dart';
import 'package:trip_planner/modules/trip-recomendation/trip_recomendation_usecase.dart';
import 'package:trip_planner/modules/trip/repository.dart';
import 'package:trip_planner/modules/trip/spec.dart';
import 'package:trip_planner/modules/trip/use_case.dart';

/// Global instance for the trip use case.
late final TripUseCase tripUseCase;

/// Global instance for the place use case.
late final PlaceUseCase placeUseCase;

/// Global instance for the trip recomendation use case.
late final TripRecomendationUseCase tripRecomendationUseCase;

/// Global instance for the search result use case.
late final SearchResultUseCase searchResultUseCase;

/// Global instance for the settings use case.
late final SettingsUseCase settingsUseCase;

/// Creates the repositories and use cases of the app.
void initializeDependencies() {
  // Repositories
  final tripRepository = newTripRepository(TripPlannerDatabase());
  final placeRepository = newPlaceRepository(http.Client());
  final tripRecomendationRepository = TripRecomendationRepository();
  final searchResultRepository = SearchResultRepository();
  final settingsRepository = newSettingsRepository(SharedPreferencesAsync());

  // Use cases
  tripUseCase = newTripUseCase(tripRepository);
  placeUseCase = newPlaceUseCase(placeRepository);
  tripRecomendationUseCase = TripRecomendationUseCase(
    tripRecomendationRepository: tripRecomendationRepository,
  );
  searchResultUseCase = SearchResultUseCase(
    searchResultRepository: searchResultRepository,
  );
  settingsUseCase = newSettingsUseCase(settingsRepository);
}
