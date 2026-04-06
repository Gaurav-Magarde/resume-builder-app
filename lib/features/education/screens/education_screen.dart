import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/education.dart';
import '../../../providers/current_resume_provider.dart';
import '../../../widgets/text_from_field_widget.dart';

class EducationEditScreen extends ConsumerStatefulWidget {
  final Education? education;
  const EducationEditScreen({super.key, this.education});

  @override
  ConsumerState<EducationEditScreen> createState() => _EducationEditScreenState();
}

class _EducationEditScreenState extends ConsumerState<EducationEditScreen> {
  final degreeController = TextEditingController();
  final institutionController = TextEditingController();
  final gradeController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();
  final descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.education != null) {
      degreeController.text = widget.education!.degree ?? '';
      institutionController.text = widget.education!.institution ?? '';
      gradeController.text = widget.education!.grade ?? '';
      startController.text = widget.education!.startDate ?? '';
      endController.text = widget.education!.endDate ?? '';
      descController.text = widget.education!.description ?? '';
    }
  }

  @override
  void dispose() {
    degreeController.dispose();
    institutionController.dispose();
    gradeController.dispose();
    startController.dispose();
    endController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Education")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFromFieldWidget(label: "Degree (e.g. B.Tech CS)", controller: degreeController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Institution / College", controller: institutionController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Grade / CGPA", controller: gradeController),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: TextFromFieldWidget(label: "Start Date", controller: startController)),
              const SizedBox(width: 12),
              Expanded(child: TextFromFieldWidget(label: "End Date", controller: endController)),
            ],
          ),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Description / Activities", controller: descController),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ref.read(currentResumeProvider.notifier).saveEducation(
                id: widget.education?.id,
                degree: degreeController.text,
                institution: institutionController.text,
                grade: gradeController.text,
                startDate: startController.text,
                endDate: endController.text,
                description: descController.text,
              );
              Navigator.pop(context);
            },
            child: const Text("Save Education"),
          ),
        ],
      ),
    );
  }
}