import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/cubit/config_cubit.dart';
import 'presentation/cubit/config_state.dart';
import 'presentation/pages/home_page.dart';

/// root app widget
/// builds theme + loads config before showing HomePage
class WhiteLabelTodoApp extends StatelessWidget {
  const WhiteLabelTodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // app reacts to config changes
    return BlocBuilder<ConfigCubit, ConfigState>(
      builder: (context, state) {
        // loading screen while config is parsed
        if (state.isLoading) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        // show error if config fails
        if (state.error != null) {
          return MaterialApp(
            home: Scaffold(
              body: Center(
                child: Text(
                  state.error!,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }

        final cfg = state.config!;

        // light theme from config colors
        final lightTheme = ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: cfg.primary,
            primary: cfg.primary,
            secondary: cfg.secondary,
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: cfg.background,
          useMaterial3: true,
        );

        // dark theme from same config
        final darkTheme = ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: cfg.primary,
            primary: cfg.primary,
            secondary: cfg.secondary,
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: cfg.background,
          useMaterial3: true,
        );

        // main app
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: cfg.appName,
          theme: lightTheme,
          darkTheme: darkTheme,

          // user override theme > config theme
          themeMode: state.overrideTheme ?? cfg.themeMode,

          home: const HomePage(),
        );
      },
    );
  }
}