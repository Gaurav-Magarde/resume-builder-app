import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/current_resume_provider.dart';
import '../../../widgets/text_from_field_widget.dart';

class ProfileEditScreen extends ConsumerStatefulWidget {
  const ProfileEditScreen({super.key});
  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final jobController = TextEditingController();
  final addressController = TextEditingController();
  final linkedinController = TextEditingController();
  final githubController = TextEditingController();
  final websiteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final p = ref.read(currentResumeProvider).profile.firstOrNull;
    if (p != null) {
      nameController.text = p.name ?? '';
      emailController.text = p.email ?? '';
      phoneController.text = p.phone ?? '';
      jobController.text = p.jobTitle ?? '';
      addressController.text = p.address ?? '';
      linkedinController.text = p.linkedin ?? '';
      githubController.text = p.github ?? '';
      websiteController.text = p.website ?? '';
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    jobController.dispose();
    addressController.dispose();
    linkedinController.dispose();
    githubController.dispose();
    websiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFromFieldWidget(label: "Full Name", controller: nameController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Job Title", controller: jobController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Email", controller: emailController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Phone", controller: phoneController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Address", controller: addressController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "LinkedIn URL", controller: linkedinController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "GitHub URL", controller: githubController),
          const SizedBox(height: 12),
          TextFromFieldWidget(label: "Personal Website", controller: websiteController),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ref.read(currentResumeProvider.notifier).saveProfile(
                name: nameController.text,
                email: emailController.text,
                phone: phoneController.text,
                jobTitle: jobController.text,
                address: addressController.text,
                linkedin: linkedinController.text,
                github: githubController.text,
                website: websiteController.text,
              );
              Navigator.pop(context);
            },
            child: const Text("Save Profile"),
          ),
        ],
      ),
    );
  }
}