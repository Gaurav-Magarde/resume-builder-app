import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/current_resume_provider.dart';
import 'certification_screen.dart';

class CertificationListScreen extends ConsumerWidget {
  const CertificationListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final certs = ref.watch(currentResumeProvider).certifications;

    return Scaffold(
      appBar: AppBar(title: const Text("Certifications")),
      body: certs.isEmpty
          ? const Center(child: Text("No certifications added yet. Tap + to add."))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: certs.length,
        itemBuilder: (context, index) {
          final cert = certs[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(cert.title ?? "No Title", style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(cert.issuingOrganisation ?? "No Org"),
              trailing: const Icon(Icons.edit, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CertificationEditScreen(certification: cert),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CertificationEditScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}