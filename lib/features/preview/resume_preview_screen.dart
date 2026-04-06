import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_builder_app/features/preview/widgets/preview_section_title.dart';
import 'package:resume_builder_app/features/preview/widgets/resume_block_widget.dart';
import 'package:resume_builder_app/providers/current_resume_provider.dart';

class ResumePreviewScreen extends ConsumerWidget {
  const ResumePreviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resume = ref.watch(currentResumeProvider);
    final p = resume.profile.isNotEmpty ? resume.profile.first : null;
    return Scaffold(
      appBar: AppBar(
        title: const Text('CV Preview'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      backgroundColor: Colors.grey.shade300,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            width: 800,
            constraints: const BoxConstraints(minHeight: 1100),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 10,
                  offset: Offset(0, 4),
                  color: Colors.black12,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (p != null) ...[
                  Center(
                    child: Column(
                      children: [
                        Text(
                          p.name ?? '',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if ((p.jobTitle ?? '').isNotEmpty)
                          Text(
                            p.jobTitle!,
                            style: const TextStyle(fontSize: 18),
                          ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: [
                            if ((p.email ?? '').isNotEmpty) Text(p.email!),
                            if ((p.phone ?? '').isNotEmpty) Text(p.phone!),
                            if ((p.address ?? '').isNotEmpty) Text(p.address!),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 32),
                ],

                if (resume.summary.isNotEmpty) ...[
                  PreviewSectionTitle(title: 'Professional Summary'),
                  ...resume.summary.map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(s.summary ?? ''),
                    ),
                  ),
                ],

                if (resume.skills.isNotEmpty) ...[
                  PreviewSectionTitle(title: 'Skills'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: resume.skills
                        .map((s) => Chip(label: Text(s.skill ?? '')))
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                ],

                if (resume.experience.isNotEmpty) ...[
                  PreviewSectionTitle(title: 'Experience'),
                  ...resume.experience.map(
                    (e) => ResumeBlockWidget(title: e.jobTitle, subtitle: e.companyName, trailing: '${e.startDate ?? ''} - ${e.endDate ?? ''}', description: e.description),
                  ),
                ],

                if (resume.projects.isNotEmpty) ...[
                  PreviewSectionTitle(title: 'Projects'),
                  ...resume.projects.map(
                    (p) => ResumeBlockWidget(title: p.title, subtitle: p.link, trailing: '${p.startDate ?? ''} - ${p.endDate ?? ''}', description: p.description),
                  ),
                ],

                if (resume.education.isNotEmpty) ...[
                  PreviewSectionTitle(title: 'Education'),
                  ...resume.education.map(
                    (e) => ResumeBlockWidget(title: e.degree, subtitle: e.institution, trailing: '${e.startDate ?? ''} - ${e.endDate ?? ''}', description: e.grade),
                  ),
                ],

                if (resume.certifications.isNotEmpty) ...[
                  PreviewSectionTitle(title: 'Certifications'),
                  ...resume.certifications.map(
                    (c) => ResumeBlockWidget(title: c.title, subtitle: c.issuingOrganisation, trailing: c.date, description: c.description),
                  ),
                ],

                if (resume.language.isNotEmpty) ...[
                  PreviewSectionTitle(title: 'Languages'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: resume.language
                        .map((l) => Chip(label: Text(l.language ?? '')))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

