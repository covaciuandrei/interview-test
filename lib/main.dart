import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'package:flutter_starting_template/assets/localization/app_localizations.dart';
import 'package:flutter_starting_template/core/app_router.dart';
import 'package:flutter_starting_template/core/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await getIt.allReady();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _appRouter = getIt<AppRouter>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _appRouter.config(
        navigatorObservers: () => [AutoRouteObserver()],
      ),
      title: 'Flutter Starting Template',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          brightness: Brightness.light,
          primary: Color(0xFF25303F),
          onPrimary: Color(0xFFFFFFFF),
          primaryContainer: Color(0xFFCDD9E8),
          onPrimaryContainer: Color(0xFF0A1520),
          secondary: Color(0xFF5F6872),
          onSecondary: Color(0xFFFFFFFF),
          secondaryContainer: Color(0xFFDDE3EA),
          onSecondaryContainer: Color(0xFF1B2329),
          tertiary: Color(0xFF9B6C42),
          onTertiary: Color(0xFFFFFFFF),
          tertiaryContainer: Color(0xFFFFDDB8),
          onTertiaryContainer: Color(0xFF321200),
          error: Color(0xFFBA1A1A),
          onError: Color(0xFFFFFFFF),
          errorContainer: Color(0xFFFFDAD6),
          onErrorContainer: Color(0xFF410002),
          surface: Color(0xFFF6F4F1),
          onSurface: Color(0xFF1A1917),
          surfaceContainerHighest: Color(0xFFE1DCD5),
          surfaceContainerHigh: Color(0xFFE7E2DC),
          surfaceContainer: Color(0xFFEDE9E4),
          surfaceContainerLow: Color(0xFFF3F0EC),
          surfaceContainerLowest: Color(0xFFF9F8F6),
          outline: Color(0xFF8F8880),
          outlineVariant: Color(0xFFD1CBC3),
          scrim: Color(0xFF000000),
          inverseSurface: Color(0xFF302E2B),
          onInverseSurface: Color(0xFFF5F0EC),
          inversePrimary: Color(0xFFA8C4DC),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF9B6C42),
          foregroundColor: Color(0xFFFFFFFF),
        ),
      ),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      localeResolutionCallback: (locale, supportedLocales) {
        Locale result;
        if (locale == null) {
          result = supportedLocales.first;
        } else {
          final Locale? supportedLocale = supportedLocales.firstWhereOrNull(
              (element) => element.languageCode == locale.languageCode);
          result = supportedLocale ?? supportedLocales.first;
        }

        Intl.defaultLocale = result.languageCode;

        return result;
      },
    );
  }
}
