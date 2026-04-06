import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_builder_app/features/profile/screens/profile_screen.dart';
import 'package:resume_builder_app/features/projects/screens/project_list_screen.dart';
import 'package:resume_builder_app/features/skills/screens/skills_list_screen.dart';
import 'package:resume_builder_app/features/summary/screens/summary_screen.dart';

import '../../providers/all_resume_provider.dart';
import '../../providers/current_resume_provider.dart';
import 'package:resume_builder_app/features/preview/resume_preview_screen.dart';

import '../certification/screens/certification_list_screen.dart';
import '../education/screens/education_list_screen.dart';
import '../experience/screens/experience_preview.dart';
import '../../widgets/resume_section_card_widget.dart';

class ResumeScreen extends ConsumerWidget {
  const ResumeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Resume"),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: InkWell(
              child: const Center(child: Text("Preview", style: TextStyle(fontWeight: FontWeight.bold))),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ResumePreviewScreen()));
              },
            ),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ResumeSectionWidget(title: "Profile", icon: Icons.person, destination: ProfileEditScreen()),
          ResumeSectionWidget(title: "Summary", icon: Icons.summarize, destination: SummaryEditScreen()),
          ResumeSectionWidget(title: "Skills", icon: Icons.star, destination: SkillListScreen()),
          ResumeSectionWidget(title: "Projects", icon: Icons.folder_copy, destination: ProjectListScreen()),
          ResumeSectionWidget(title: "Experience", icon: Icons.work, destination: ExperienceListScreen()),
          ResumeSectionWidget(title: "Education", icon: Icons.school, destination: EducationListScreen()),
          ResumeSectionWidget(title: "Certification", icon: Icons.workspace_premium, destination: CertificationListScreen()),

          SizedBox(height: 80),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: FloatingActionButton.extended(
          onPressed: () {
            final currentData = ref.read(currentResumeProvider);
            final activeId = ref.read(activeResumeIdProvider);

            ref.read(allResumesProvider.notifier).saveResume(currentData, activeId);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Resume Saved Successfully!")),
            );
            Navigator.pop(context);
          },
          icon: const Icon(Icons.save),
          label: const Text("Save Complete Resume", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}