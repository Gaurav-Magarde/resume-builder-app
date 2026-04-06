import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/current_resume_provider.dart';
import '../models/skills.dart';
import '../../../widgets/text_from_field_widget.dart';

class SkillEditScreen extends ConsumerStatefulWidget {
  final Skills? skill;
  const SkillEditScreen({super.key, this.skill});

  @override
  ConsumerState<SkillEditScreen> createState() => _SkillEditScreenState();
}

class _SkillEditScreenState extends ConsumerState<SkillEditScreen> {
  final skillController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.skill != null) {
      skillController.text = widget.skill!.skill ?? '';
    }
  }

  @override
  void dispose() {
    skillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.skill == null ? "Add Skill" : "Edit Skill")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFromFieldWidget(label: "Skill (e.g. Flutter, Dart)", controller: skillController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref.read(currentResumeProvider.notifier).saveSkill(
                  id: widget.skill?.id,
                  skillName: skillController.text,
                );
                Navigator.pop(context);
              },
              child: Text(widget.skill == null ? "Add Skill" : "Save Skill"),
            ),
          ],
        ),
      ),
    );
  }
}