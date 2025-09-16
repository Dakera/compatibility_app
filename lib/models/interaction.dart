import '../classes/medication.dart';
import '../services/json_data_service.dart';
import '../classes/interaction_rule.dart';
import 'package:collection/collection.dart';

enum InteractionSeverity { red, yellow, green }

class Interaction {
  final List<String> medicationNames;
  final InteractionSeverity severity;
  final String description;

  Interaction({
    required this.medicationNames,
    required this.severity,
    required this.description,
  });
}

List<Interaction> generateInteractions(List<Medication> medications) {
  final List<Interaction> interactions = [];
  final rules = JsonDataService().allInteractionRules;

  for (int i = 0; i < medications.length; i++) {
    for (int j = i + 1; j < medications.length; j++) {
      final medA = medications[i];
      final medB = medications[j];

      // Проверяем каждое правило
      for (final rule in rules) {
        bool match = false;

        // Вариант 1: Правило основано на ID препаратов
        if (rule.medications.length == 2) {
          if ((rule.medications.contains(medA.id) && rule.medications.contains(medB.id))) {
            match = true;
          }
        }
        
        // Вариант 2: Правило основано на группах препаратов
        else if (rule.groups.isNotEmpty) {
          // Проверяем, есть ли совпадение по группам
          bool medAHasRuleGroup = medA.group.any((g) => rule.groups.contains(g));
          bool medBHasRuleGroup = medB.group.any((g) => rule.groups.contains(g));
          if (medAHasRuleGroup && medBHasRuleGroup) {
            match = true;
          }
        }

        if (match) {
          interactions.add(Interaction(
            medicationNames: [medA.name, medB.name],
            severity: rule.severity,
            description: rule.description,
          ));
        }
      }
      
      // Если взаимодействие не найдено, добавляем "зеленое" по умолчанию
      if (!interactions.any((i) => i.medicationNames.contains(medA.name) && i.medicationNames.contains(medB.name))) {
         interactions.add(Interaction(
          medicationNames: [medA.name, medB.name],
          severity: InteractionSeverity.green,
          description:
              'Взаимодействие между ${medA.name} и ${medB.name} не обнаружено.',
        ));
      }
    }
  }

  // Сортируем взаимодействия, чтобы красные были вверху
  interactions.sort((a, b) => b.severity.index.compareTo(a.severity.index));

  return interactions;
}