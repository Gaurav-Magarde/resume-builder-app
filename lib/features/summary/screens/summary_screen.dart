import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/current_resume_provider.dart';

class SummaryEditScreen extends ConsumerStatefulWidget {
  const SummaryEditScreen({super.key});

  @override
  ConsumerState<SummaryEditScreen> createState() => _SummaryEditScreenState();
}

class _SummaryEditScreenState extends ConsumerState<SummaryEditScreen> {
  final summaryController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final s = ref.read(currentResumeProvider).summary.firstOrNull;
    if (s != null) summaryController.text = s.summary ?? '';
  }

  @override
  void dispose() {
    summaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Professional Summary")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: summaryController,
              maxLines: 8, // Great for large blocks of text
              decoration: const InputDecoration(
                labelText: "Write your summary here...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref.read(currentResumeProvider.notifier).saveSummary(
                  summaryText: summaryController.text,
                );
                Navigator.pop(context);
              },
              child: const Text("Save Summary"),
            ),
          ],
        ),
      ),
    );
  }
}