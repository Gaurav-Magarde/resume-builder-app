import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/projects.dart';
import '../../../providers/current_resume_provider.dart';
import '../../../widgets/text_from_field_widget.dart';

class ProjectEditScreen extends ConsumerStatefulWidget {
  final Project? project;
  const ProjectEditScreen({super.key, this.project});

  @override
  ConsumerState<ProjectEditScreen> createState() => _ProjectEditScreenState();
}

class _ProjectEditScreenState extends ConsumerState<ProjectEditScreen> {
  final titleController = TextEditingController();
  final linkController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();
  final descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.project != null) {
      titleController.text = widget.project!.title ?? '';
      linkController.text = widget.project!.link ?? '';
      startController.text = widget.project!.startDate ?? '';
      endController.text = widget.project!.endDate ?? '';
      descController.text = widget.project!.description ?? '';
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    linkController.dispose();
    startController.dispose();
    endController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Project Details")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFromFieldWidget(label: "Project Title", controller: titleController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Project Link (GitHub/Live)", controller: linkController),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: TextFromFieldWidget(label: "Start Date", controller: startController)),
              const SizedBox(width: 12),
              Expanded(child: TextFromFieldWidget(label: "End Date", controller: endController)),
            ],
          ),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Description & Tech Stack", controller: descController),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ref.read(currentResumeProvider.notifier).saveProject(
                id: widget.project?.id,
                title: titleController.text,
                link: linkController.text,
                startDate: startController.text,
                endDate: endController.text,
                description: descController.text,
              );
              Navigator.pop(context);
            },
            child: const Text("Save Project"),
          ),
        ],
      ),
    );
  }
}