import 'package:equatable/equatable.dart';

class UiComponentsConfig extends Equatable {
  final bool showAddButton;
  final bool showSearchBar;
  final bool showFilters;

  const UiComponentsConfig({
    required this.showAddButton,
    required this.showSearchBar,
    required this.showFilters,
  });

  factory UiComponentsConfig.fromJson(Map<String, dynamic> json) {
    return UiComponentsConfig(
      showAddButton: (json['showAddButton'] as bool?) ?? true,
      showSearchBar: (json['showSearchBar'] as bool?) ?? true,
      showFilters: (json['showFilters'] as bool?) ?? true,
    );
  }

  @override
  List<Object?> get props => [showAddButton, showSearchBar, showFilters];
}