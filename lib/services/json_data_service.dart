import 'dart:convert';
import 'package:flutter/services.dart';
import '../classes/medication.dart';
import '../classes/medication_instruction.dart';
import '../classes/interaction_rule.dart';
import 'package:collection/collection.dart';

class JsonDataService {
  static final JsonDataService _instance = JsonDataService._internal();
  factory JsonDataService() => _instance;
  JsonDataService._internal();

  List<Medication> _medications = [];
  List<MedicationInstruction> _instructions = [];
  List<InteractionRule> _interactionRules = [];

  List<Medication> get allMedications => List.unmodifiable(_medications);
  List<MedicationInstruction> get allInstructions => List.unmodifiable(_instructions);
  List<InteractionRule> get allInteractionRules => List.unmodifiable(_interactionRules);

  Future<void> loadData() async {
    final String jsonString = await rootBundle.loadString('assets/data/medications_data.json');
    final Map<String, dynamic> jsonData = json.decode(jsonString);

    _medications = (jsonData['medications'] as List)
        .map((item) => Medication.fromJson(item))
        .toList();

    _instructions = (jsonData['instructions'] as List)
        .map((item) => MedicationInstruction.fromJson(item))
        .toList();

    // НОВОЕ: Загрузка правил взаимодействий
    final String rulesString = await rootBundle.loadString('assets/data/interaction_rules.json');
    final List<dynamic> rulesJson = json.decode(rulesString);
    _interactionRules = rulesJson.map((item) => InteractionRule.fromJson(item)).toList();
  }

  Medication? getMedicationById(String id) {
    return _medications.firstWhereOrNull((med) => med.id == id);
  }

  MedicationInstruction? getInstructionById(String id) {
    return _instructions.firstWhereOrNull((instr) => instr.id == id);
  }
}