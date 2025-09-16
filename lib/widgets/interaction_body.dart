import 'package:flutter/material.dart';
import '../models/interaction.dart';
import 'interaction_card.dart';
import 'package:compatibility_app/classes/medication.dart';
import 'package:compatibility_app/classes/medication_instruction.dart';
import 'package:collection/collection.dart';

class InteractionBody extends StatelessWidget {
  final TextEditingController medController;
  final List<Medication> selectedMedications;
  final List<Interaction> foundInteractions;
  final void Function() onCheck;
  final void Function() onClear;
  final void Function(Medication) onRemoveMed;
  final void Function(String) onAddMed;
  final void Function(Medication) onTrackMed;
  // ДОБАВЛЕНО: Новый параметр для получения всех инструкций
  final List<MedicationInstruction> allInstructions;

  const InteractionBody({
    super.key,
    required this.medController,
    required this.selectedMedications,
    required this.foundInteractions,
    required this.onCheck,
    required this.onClear,
    required this.onRemoveMed,
    required this.onAddMed,
    required this.onTrackMed,
    required this.allInstructions, // ИНИЦИАЛИЗАЦИЯ НОВОГО ПОЛЯ
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: medController,
            decoration: InputDecoration(
              labelText: 'Введите название препарата',
              suffixIcon: IconButton(
                onPressed: () => onAddMed(medController.text),
                icon: const Icon(Icons.add_circle),
              ),
            ),
            onSubmitted: (value) => onAddMed(value),
          ),
          if (selectedMedications.isNotEmpty)
            Container(
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(top: 16),
              child: Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: selectedMedications.map((medication) {
                  return Chip(
                    label: Text(medication.name),
                    onDeleted: () => onRemoveMed(medication),
                  );
                }).toList(),
              ),
            ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: selectedMedications.length >= 2 ? onCheck : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedMedications.length >= 2 ? Colors.blue : Colors.grey,
                ),
                child: const Text('Проверить взаимодействия'),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: onClear,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                child: const Text('Очистить'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (foundInteractions.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: foundInteractions.length,
                itemBuilder: (context, index) {
                  final interaction = foundInteractions[index];
                  // НАЙДЕНО: Находим Medication и MedicationInstruction для каждого имени
                  final List<Medication> medicationsInvolved = interaction.medicationNames
                      .map((medName) => selectedMedications.firstWhereOrNull((med) => med.name == medName))
                      .whereNotNull()
                      .toList();

                  final List<MedicationInstruction> instructionsInvolved = medicationsInvolved
                      .map((med) => allInstructions.firstWhereOrNull((instr) => instr.id == med.instructionId))
                      .whereNotNull()
                      .toList();

                  return InteractionCard(
                    interaction: interaction,
                    onTrackMed: onTrackMed,
                    medicationsInvolved: medicationsInvolved, // ПЕРЕДАНО: Список найденных препаратов
                    instructionsInvolved: instructionsInvolved, // ПЕРЕДАНО: Список найденных инструкций
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
