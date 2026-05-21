import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/cubit/preferences_cubit.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/cubit/preferences_state.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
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

  // Load preferences before app starts.
  final preferencesCubit = GetIt.I<PreferencesCubit>()..loadPreferences();

  // Pre-load instructor data so Settings opens instantly.
  final instructorSettingsCubit = GetIt.I<InstructorSettingsCubit>()
    ..getCurrentInstructor();

  // Pre-load student data so Settings opens instantly.
  final studentSettingsCubit = GetIt.I<StudentSettingsCubit>()
    ..getCurrentStudent();
  // await Supabase.instance.client.auth.signOut(); //temporary sign out code

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiBlocProvider(
        // Provide same cubit instances everywhere (won't dispose on tree removal).
        providers: [
          BlocProvider.value(value: preferencesCubit),
          BlocProvider.value(value: instructorSettingsCubit),
          BlocProvider.value(value: studentSettingsCubit),
        ],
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
          listener: (context, state) {
            if (state is PreferencesLoadedState) {
              final newLocale = Locale(state.preferences.language);
              if (context.locale != newLocale) {
                context.setLocale(newLocale);
              }
            }
          },
          builder: (context, state) {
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
// flutter pub run build_runner build --delete-conflicting-outputs





// what you should do 
// the data show in the dashboard and display 
// the dashboard should filter on the date if seven or less or more you soud classyfy 
// may be the assignment filter 
// the last assignment and then filter 
// the top and bottom also do the same 
//the total degree not graded shoud be summetion 