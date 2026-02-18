import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_task/domain/models/app_config.dart';

/// holds global config state for the app
class ConfigState extends Equatable {
  // loading flag while config is being fetched/parsing
  final bool isLoading;

  // parsed config model
  final AppConfig? config;

  // error message if something goes wrong
  final String? error;

  // optional theme override by user
  final ThemeMode? overrideTheme;

  const ConfigState({
    required this.isLoading,
    this.config,
    this.error,
    this.overrideTheme,
  });

  // initial state before config loads
  factory ConfigState.initial() => const ConfigState(isLoading: true);

  // copy helper to update state safely
  ConfigState copyWith({
    bool? isLoading,
    AppConfig? config,
    String? error,
    ThemeMode? overrideTheme,
  }) {
    return ConfigState(
      isLoading: isLoading ?? this.isLoading,
      config: config ?? this.config,
      error: error,
      overrideTheme: overrideTheme ?? this.overrideTheme,
    );
  }

  // equatable helps bloc detect real state changes
  @override
  List<Object?> get props => [
    isLoading,
    config,
    error,
    overrideTheme,
  ];
}