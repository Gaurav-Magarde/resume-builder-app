import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_builder_app/features/home/resume_screen.dart';

import '../../providers/all_resume_provider.dart';
import '../../providers/current_resume_provider.dart';
import '../../utils/pdf_generator.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedResumes = ref.watch(allResumesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Resumes"),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: savedResumes.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.insert_drive_file_outlined, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text("No resumes yet.", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text("Tap + to create your first resume!"),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: savedResumes.length,
        itemBuilder: (context, index) {
          final resume = savedResumes[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: const Icon(Icons.description),
              ),
              title: Text(resume.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text("Tap to edit"),
              onTap: () {

                ref.read(currentResumeProvider.notifier).loadResume(resume.data);

                ref.read(activeResumeIdProvider.notifier).state = resume.id;

                Navigator.push(context, MaterialPageRoute(builder: (context) => const ResumeScreen()));
              },
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.picture_as_pdf, color: Colors.redAccent),
                    tooltip: "Download PDF",
                    onPressed: ()async {
                      await PdfGenerator.generateAndDownloadPdf(resume.data);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("PDF Generated!")),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.grey),
                    onPressed: () {
                      ref.read(allResumesProvider.notifier).deleteResume(resume.id);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {

          ref.read(currentResumeProvider.notifier).clearResume();

          ref.read(activeResumeIdProvider.notifier).state = null;

          Navigator.push(context, MaterialPageRoute(builder: (context) => const ResumeScreen()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}