import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/infrastructure.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/intl_state.dart';
import 'package:trip_planner/infrastructure/presentation/app/theme/theme.dart';
import 'package:trip_planner/infrastructure/presentation/app/theme/theme_provider.dart';
import 'package:trip_planner/infrastructure/presentation/bottom-navigator/bottom_navigator_screen.dart';
import 'package:trip_planner/infrastructure/presentation/bottom-navigator/bottom_navigator_state.dart';
import 'package:trip_planner/infrastructure/presentation/home/home_state.dart';
import 'package:trip_planner/infrastructure/presentation/trip/trip_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: WidgetsBinding.instance);

  initializeDependencies();

  // The splash stays until the saved language and theme are loaded, so the app
  // opens directly on them.
  final intlProvider = IntlProvider();
  final themeProvider = ThemeProvider();
  await (intlProvider.loadLanguage(), themeProvider.loadTheme()).wait;

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: intlProvider),
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider(create: (_) => BottomNavigatorProvider()),
        ChangeNotifierProvider(
          create: (_) => HomeProvider(
            tripRecomendationUseCase: tripRecomendationUseCase,
            searchResultUseCase: searchResultUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => TripProvider(
            tripUseCase: tripUseCase,
            personUseCase: personUseCase,
            stopUseCase: stopUseCase,
          ),
        ),
      ],
      child: const _TripPlannerApp(),
    ),
  );

  // Only after runApp, so the first frame is already the app's.
  FlutterNativeSplash.remove();
}

/// Root widget of the application.
class _TripPlannerApp extends StatelessWidget {
  const _TripPlannerApp();

  @override
  Widget build(BuildContext context) {
    final intlProvider = context.watch<IntlProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      locale: intlProvider.locale,
      theme: lightTheme,
      darkTheme: darkTheme,
      home: BottomNavigatorScreen(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('pt', 'BR'),
        Locale('es', 'ES'),
      ],
    );
  }
}
