import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/certification.dart';
import '../../../providers/current_resume_provider.dart';
import '../../../widgets/text_from_field_widget.dart';

class CertificationEditScreen extends ConsumerStatefulWidget {
  final Certification? certification;
  const CertificationEditScreen({super.key, this.certification});

  @override
  ConsumerState<CertificationEditScreen> createState() => _CertificationEditScreenState();
}

class _CertificationEditScreenState extends ConsumerState<CertificationEditScreen> {
  final titleController = TextEditingController();
  final orgController = TextEditingController();
  final dateController = TextEditingController();
  final descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.certification != null) {
      titleController.text = widget.certification!.title ?? '';
      orgController.text = widget.certification!.issuingOrganisation ?? '';
      dateController.text = widget.certification!.date ?? '';
      descController.text = widget.certification!.description ?? '';
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    orgController.dispose();
    dateController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Certification")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFromFieldWidget(label: "Certification Title", controller: titleController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Issuing Organization", controller: orgController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Date Earned", controller: dateController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Description / Credential ID", controller: descController),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ref.read(currentResumeProvider.notifier).saveCertification(
                id: widget.certification?.id,
                title: titleController.text,
                issuingOrganisation: orgController.text,
                date: dateController.text,
                description: descController.text,
              );
              Navigator.pop(context);
            },
            child: const Text("Save Certification"),
          ),
        ],
      ),
    );
  }
}