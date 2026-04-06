import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_builder_app/features/projects/screens/project_screen.dart';
import '../../../providers/current_resume_provider.dart';

class ProjectListScreen extends ConsumerWidget {
  const ProjectListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(currentResumeProvider).projects;

    return Scaffold(
      appBar: AppBar(title: const Text("Projects")),
      body: projects.isEmpty
          ? const Center(child: Text("No projects added yet. Tap + to add."))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final proj = projects[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(proj.title ?? "No Title", style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(proj.link ?? "No Link"),
              trailing: const Icon(Icons.edit, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProjectEditScreen(project: proj),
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
            MaterialPageRoute(builder: (_) => const ProjectEditScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}