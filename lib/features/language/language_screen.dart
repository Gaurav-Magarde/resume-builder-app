import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/current_resume_provider.dart';
import 'language.dart';
import '../../widgets/text_from_field_widget.dart';

class LanguageEditScreen extends ConsumerStatefulWidget {
  final Language? language;
  const LanguageEditScreen({super.key, this.language});

  @override
  ConsumerState<LanguageEditScreen> createState() => _LanguageEditScreenState();
}

class _LanguageEditScreenState extends ConsumerState<LanguageEditScreen> {
  final langController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.language != null) {
      langController.text = widget.language!.language ?? '';
    }
  }

  @override
  void dispose() {
    langController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.language == null ? "Add Language" : "Edit Language")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFromFieldWidget(label: "Language (e.g. English, Hindi)", controller: langController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref.read(currentResumeProvider.notifier).saveLanguage(
                  id: widget.language?.id,
                  languageName: langController.text,
                );
                Navigator.pop(context);
              },
              child: Text(widget.language == null ? "Add Language" : "Save Language"),
            ),
          ],
        ),
      ),
    );
  }
}