import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/current_resume_provider.dart';
import 'experience_edit_screen.dart';
// Make sure to import your models and the edit screen!
// import '../models/experience.dart';
// import 'experience_edit_screen.dart';

class ExperienceListScreen extends ConsumerWidget {
  const ExperienceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch only the experience list
    final experiences = ref.watch(currentResumeProvider).experience;

    return Scaffold(
      appBar: AppBar(title: const Text("Work Experience")),
      body: experiences.isEmpty
          ? const Center(child: Text("No experience added yet. Tap + to add."))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: experiences.length,
        itemBuilder: (context, index) {
          final exp = experiences[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(exp.jobTitle ?? "No Title", style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(exp.companyName ?? "No Company"),
              trailing: const Icon(Icons.edit, color: Colors.grey),
              onTap: () {
                // Open Edit Screen WITH data
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExperienceEditScreen(experience: exp),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Open Edit Screen WITHOUT data (Blank)
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ExperienceEditScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}