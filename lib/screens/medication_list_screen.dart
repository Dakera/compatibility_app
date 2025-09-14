import 'package:flutter/material.dart';
//import '../data/mock_medications.dart';
import 'medication_detail_screen.dart';
import 'package:compatibility_app/services/json_data_service.dart'; 

class MedicationListScreen extends StatelessWidget {
  const MedicationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final medications = JsonDataService().allMedications;
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Medications'),
      ),
      body: ListView.builder(
        itemCount: medications.length,
        itemBuilder: (context, index) {
          final medication = medications[index];
          return ListTile(
            title: Text(medication.name),
            subtitle: Text(medication.activeIngredient),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MedicationDetailScreen(medication: medication),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
