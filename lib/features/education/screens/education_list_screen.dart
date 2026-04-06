import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/current_resume_provider.dart';
import 'education_screen.dart';

class EducationListScreen extends ConsumerWidget {
  const EducationListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final educationList = ref.watch(currentResumeProvider).education;

    return Scaffold(
      appBar: AppBar(title: const Text("Education")),
      body: educationList.isEmpty
          ? const Center(child: Text("No education added yet. Tap + to add."))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: educationList.length,
        itemBuilder: (context, index) {
          final edu = educationList[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(edu.degree ?? "No Degree", style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(edu.institution ?? "No Institution"),
              trailing: const Icon(Icons.edit, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EducationEditScreen(education: edu),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EducationEditScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}