import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/cubit/preferences_cubit.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/cubit/preferences_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:sizer/sizer.dart';
import 'core/setup.dart';
import 'core/theme/app_theme.dart';
import 'core/di/configure_dependencies.dart';
import 'core/navigation/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await setup();
  await configureDependencies();

  // Get the global cubit and load saved prefs before app starts.
  final preferencesCubit = GetIt.I<PreferencesCubit>()..loadPreferences();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: BlocProvider.value(
        // Provide the same cubit instance everywhere (don't dispose on tree removal).
        value: preferencesCubit,
        child: const MainApp(),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, screenType) {
        return BlocConsumer<PreferencesCubit, PreferencesState>(
          // Apply language change to easy_localization.
          listener: (context, state) {
            if (state is PreferencesLoadedState) {
              final newLocale = Locale(state.preferences.language);
              if (context.locale != newLocale) {
                context.setLocale(newLocale);
              }
            }
          },
          builder: (context, state) {
            // Read dark mode from state, default false if not loaded yet.
            final isDarkMode = state is PreferencesLoadedState
                ? state.preferences.isDarkMode
                : false;

            return MaterialApp.router(
              routerConfig: AppRouter.router,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              debugShowCheckedModeBanner: false,
            );
          },
        );
      },
    );
  }
}
