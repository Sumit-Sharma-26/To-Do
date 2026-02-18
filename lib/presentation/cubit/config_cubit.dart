import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_task/domain/models/app_config.dart';
import 'config_state.dart';

/// manages global app config (theme + white-label settings)
class ConfigCubit extends Cubit<ConfigState> {
  ConfigCubit() : super(ConfigState.initial());

  // load config from JSON string
  void loadFromJson(String jsonString) {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final map = json.decode(jsonString) as Map<String, dynamic>;

      // parse into config model
      final config = AppConfig.fromJson(map);

      emit(state.copyWith(
        isLoading: false,
        config: config,
      ));
    } catch (e) {
      // show error if parsing fails
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  // switch between light and dark theme
  void toggleTheme() {
    if (state.config == null) return;

    final current = state.overrideTheme ?? state.config!.themeMode;
    final next =
    current == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

    emit(state.copyWith(overrideTheme: next));
  }
}