import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_builder_app/features/skills/screens/skills_screen.dart';
import '../../../providers/current_resume_provider.dart';


// --- THE LIST SCREEN ---
class SkillListScreen extends ConsumerWidget {
  const SkillListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skills = ref.watch(currentResumeProvider).skills;

    return Scaffold(
      appBar: AppBar(title: const Text("Skills")),
      body: skills.isEmpty
          ? const Center(child: Text("No skills added yet. Tap + to add."))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: skills.length,
        itemBuilder: (context, index) {
          final skillItem = skills[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(skillItem.skill ?? "Unnamed Skill", style: const TextStyle(fontWeight: FontWeight.bold)),
              trailing: const Icon(Icons.edit, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SkillEditScreen(skill: skillItem),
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
            MaterialPageRoute(builder: (_) => const SkillEditScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
