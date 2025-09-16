import 'package:flutter/material.dart';
import '../models/interaction.dart';
import '../classes/medication_instruction.dart';
import 'package:compatibility_app/classes/medication.dart';
import 'package:collection/collection.dart';

class InteractionCard extends StatelessWidget {
  final Interaction interaction;
  final void Function(Medication) onTrackMed;
  // ДОБАВЛЕНО: Теперь получаем списки необходимых препаратов и инструкций
  final List<Medication> medicationsInvolved;
  final List<MedicationInstruction> instructionsInvolved;

  const InteractionCard({
    super.key,
    required this.interaction,
    required this.onTrackMed,
    required this.medicationsInvolved, // ИНИЦИАЛИЗАЦИЯ НОВОГО ПОЛЯ
    required this.instructionsInvolved, // ИНИЦИАЛИЗАЦИЯ НОВОГО ПОЛЯ
  });

  Color getColor(InteractionSeverity severity) {
    switch (severity) {
      case InteractionSeverity.red:
        return Colors.red;
      case InteractionSeverity.yellow:
        return Colors.orange;
      case InteractionSeverity.green:
        return Colors.green;
    }
  }

  Icon getSeverityIcon(InteractionSeverity severity) {
    switch (severity) {
      case InteractionSeverity.red:
        return const Icon(Icons.block, color: Colors.red);
      case InteractionSeverity.yellow:
        return const Icon(Icons.error_outline, color: Colors.orange);
      case InteractionSeverity.green:
        return const Icon(Icons.check_circle_outline, color: Colors.green);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                getSeverityIcon(interaction.severity),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Взаимодействие между ${interaction.medicationNames.join(' и ')}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: getColor(interaction.severity),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(interaction.description),
            const Divider(height: 24),
            ...medicationsInvolved.map((med) {
              final instruction = instructionsInvolved.firstWhereOrNull((instr) => instr.id == med.instructionId);
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          med.name,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        if (instruction != null) ...[
                          if (instruction.warningsSection != null && instruction.warningsSection!.isNotEmpty)
                            Text('⚠️ ${instruction.warningsSection!}'),
                          if (instruction.interactionsSection != null && instruction.interactionsSection!.isNotEmpty)
                            Text('💊 ${instruction.interactionsSection!}'),
                          if (instruction.usageSection != null && instruction.usageSection!.isNotEmpty)
                            Text('📋 ${instruction.usageSection!}'),
                        ] else ...[
                          const Text('Инструкция не найдена.'),
                        ],
                        const SizedBox(height: 4),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.bookmark_add_outlined),
                            label: const Text('Отслеживать'),
                            onPressed: () {
                              onTrackMed(med);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
