import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/experience.dart';
import '../../../providers/current_resume_provider.dart';
import '../../../widgets/text_from_field_widget.dart';

class ExperienceEditScreen extends ConsumerStatefulWidget {
  final Experience? experience;
  const ExperienceEditScreen({super.key, this.experience});

  @override
  ConsumerState<ExperienceEditScreen> createState() => _ExperienceEditScreenState();
}

class _ExperienceEditScreenState extends ConsumerState<ExperienceEditScreen> {
  final titleController = TextEditingController();
  final companyController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();
  final descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.experience != null) {
      titleController.text = widget.experience!.jobTitle ?? '';
      companyController.text = widget.experience!.companyName ?? '';
      startController.text = widget.experience!.startDate ?? '';
      endController.text = widget.experience!.endDate ?? '';
      descController.text = widget.experience!.description ?? '';
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    companyController.dispose();
    startController.dispose();
    endController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Work Experience")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFromFieldWidget(label: "Job Title", controller: titleController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Company Name", controller: companyController),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: TextFromFieldWidget(label: "Start Date", controller: startController)),
              const SizedBox(width: 12),
              Expanded(child: TextFromFieldWidget(label: "End Date", controller: endController)),
            ],
          ),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Description / Responsibilities", controller: descController),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ref.read(currentResumeProvider.notifier).saveExperience(
                id: widget.experience?.id,
                jobTitle: titleController.text,
                companyName: companyController.text,
                startDate: startController.text,
                endDate: endController.text,
                description: descController.text,
              );
              Navigator.pop(context);
            },
            child: const Text("Save Experience"),
          ),
        ],
      ),
    );
  }
}