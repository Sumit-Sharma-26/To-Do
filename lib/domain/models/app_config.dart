import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:todo_task/core/utils/color_parser.dart';
import 'dynamic_button_config.dart';
import 'ui_components_config.dart';

/// app config parsed from API / JSON
class AppConfig extends Equatable {
  final String appName;
  final String applicationId;
  final ThemeMode themeMode;

  final Color primary;
  final Color secondary;
  final Color background;

  final UiComponentsConfig components;
  final List<String> filters;
  final List<DynamicButtonConfig> dynamicButtons;

  const AppConfig({
    required this.appName,
    required this.applicationId,
    required this.themeMode,
    required this.primary,
    required this.secondary,
    required this.background,
    required this.components,
    required this.filters,
    required this.dynamicButtons,
  });

  // build config from JSON
  factory AppConfig.fromJson(Map<String, dynamic> json) {
    final theme = (json['themeMode'] as String?)?.toLowerCase() ?? 'light';

    final colors =
        (json['colors'] as Map<String, dynamic>?) ?? {};

    final comps =
        (json['components'] as Map<String, dynamic>?) ?? {};

    final filters =
        (json['filters'] as List?)
            ?.map((e) => e.toString())
            .toList() ??
            const ['all'];

    final dynButtons =
        (json['dynamicButtons'] as List?)
            ?.map((e) =>
            DynamicButtonConfig.fromJson(e as Map<String, dynamic>))
            .toList() ??
            const <DynamicButtonConfig>[];

    return AppConfig(
      appName: json['appName'] as String? ?? 'To-Do',
      applicationId:
      json['applicationId'] as String? ?? 'com.example.todo_task',

      themeMode:
      theme == 'dark' ? ThemeMode.dark : ThemeMode.light,

      primary: ColorParser.fromHex(
          colors['primary'] as String? ?? '#6750A4'),

      secondary: ColorParser.fromHex(
          colors['secondary'] as String? ?? '#625B71'),

      background: ColorParser.fromHex(
          colors['background'] as String? ?? '#FFFFFF'),

      components: UiComponentsConfig.fromJson(comps),
      filters: filters,
      dynamicButtons: dynButtons,
    );
  }

  @override
  List<Object?> get props => [
    appName,
    applicationId,
    themeMode,
    primary,
    secondary,
    background,
    components,
    filters,
    dynamicButtons,
  ];
}