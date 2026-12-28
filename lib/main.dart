import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/infrastructure/infrastructure.dart';
import 'package:trip_planner/infrastructure/presentation/app/intl/app_localizations.dart';
import 'package:trip_planner/infrastructure/presentation/app_state.dart';
import 'package:trip_planner/infrastructure/presentation/features/trip/register/state.dart';
import 'package:trip_planner/infrastructure/presentation/home/home_state.dart';
import 'package:trip_planner/infrastructure/presentation/shared/layout/shell.dart';
import 'package:trip_planner/infrastructure/presentation/shared/layout/shell_state.dart';
import 'package:trip_planner/infrastructure/presentation/theme.dart';
import 'package:trip_planner/infrastructure/presentation/trip/trip_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: WidgetsBinding.instance);

  initializeDependencies();

  // The splash stays until the saved language and theme are loaded, so the app
  // opens directly on them.
  final appState = AppState();
  await appState.loadSettings();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: appState),
        ChangeNotifierProvider(create: (_) => ShellState()),
        // Here and not in its screen because changing tabs recreates the screen,
        // and what was typed would be lost.
        ChangeNotifierProvider(create: (_) => TripRegisterState()),
        ChangeNotifierProvider(
          create: (_) => HomeProvider(
            tripRecomendationUseCase: tripRecomendationUseCase,
            searchResultUseCase: searchResultUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              TripProvider(tripUseCase: tripUseCase, stopUseCase: stopUseCase),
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
    final appState = context.watch<AppState>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: switch (appState.theme) {
        .system => ThemeMode.system,
        .light => ThemeMode.light,
        .dark => ThemeMode.dark,
      },
      locale: switch (appState.language) {
        final language? => Locale(language.code),
        null => null,
      },
      theme: lightTheme,
      darkTheme: darkTheme,
      home: const AppShell(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // English comes first because it is the one used when the device's language
      // isn't supported.
      supportedLocales: const [Locale('en'), Locale('pt'), Locale('es')],
    );
  }
}
