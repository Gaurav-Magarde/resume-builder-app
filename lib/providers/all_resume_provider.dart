import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:uuid/uuid.dart';
import 'current_resume_provider.dart';

class SavedResume {
  final String id;
  final String title;
  final CurrentResumeProviderState data;

  SavedResume({
    required this.id,
    required this.title,
    required this.data,
  });
}


final activeResumeIdProvider = StateProvider<String?>((ref) => null);

final allResumesProvider = NotifierProvider<AllResumesNotifier, List<SavedResume>>(() {
  return AllResumesNotifier();
});

class AllResumesNotifier extends Notifier<List<SavedResume>> {
  @override
  List<SavedResume> build() {
    return [];
  }

  void saveResume(CurrentResumeProviderState currentData, String? existingId) {
    final id = existingId ?? const Uuid().v4();

    final name = currentData.profile.isNotEmpty ? currentData.profile.first.name : null;
    final displayTitle = (name != null && name.isNotEmpty) ? "$name's Resume" : "Untitled Resume";

    final newSavedResume = SavedResume(id: id, title: displayTitle, data: currentData);

    if (existingId == null) {
      state = [...state, newSavedResume];
    } else {
      final index = state.indexWhere((r) => r.id == id);
      if (index != -1) {
        final updatedList = List<SavedResume>.from(state);
        updatedList[index] = newSavedResume;
        state = updatedList;
      }
    }
  }

  void deleteResume(String id) {
    state = state.where((r) => r.id != id).toList();
  }
}