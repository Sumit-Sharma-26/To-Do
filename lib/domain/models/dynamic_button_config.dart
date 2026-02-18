import 'package:equatable/equatable.dart';

class DynamicButtonConfig extends Equatable {
  final String id;
  final String label;
  final String action;

  const DynamicButtonConfig({
    required this.id,
    required this.label,
    required this.action,
  });

  factory DynamicButtonConfig.fromJson(Map<String, dynamic> json) {
    return DynamicButtonConfig(
      id: json['id'] as String,
      label: json['label'] as String,
      action: json['action'] as String,
    );
  }

  @override
  List<Object?> get props => [id, label, action];
}