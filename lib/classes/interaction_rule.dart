import 'package:compatibility_app/models/interaction.dart';

class InteractionRule {
  final List<String> medications;
  final List<String> groups;
  final InteractionSeverity severity;
  final String description;

  InteractionRule({
    required this.medications,
    required this.groups,
    required this.severity,
    required this.description,
  });

  factory InteractionRule.fromJson(Map<String, dynamic> json) {
    return InteractionRule(
      medications: List<String>.from(json['medications'] as List),
      groups: List<String>.from(json['groups'] as List),
      severity: _stringToSeverity(json['severity'] as String),
      description: json['description'] as String,
    );
  }

  static InteractionSeverity _stringToSeverity(String severity) {
    switch (severity.toLowerCase()) {
      case 'red':
        return InteractionSeverity.red;
      case 'yellow':
        return InteractionSeverity.yellow;
      case 'green':
        return InteractionSeverity.green;
      default:
        return InteractionSeverity.green; // Значение по умолчанию
    }
  }
}