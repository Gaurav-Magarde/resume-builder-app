import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../features/certification/models/certification.dart';
import '../features/education/models/education.dart';
import '../features/experience/models/experience.dart';
import '../features/language/language.dart';
import '../features/profile/models/profile.dart';
import '../features/projects/models/projects.dart';
import '../features/skills/models/skills.dart';
import '../features/summary/model/summary.dart';

final currentResumeProvider =
NotifierProvider<CurrentResumeProvider, CurrentResumeProviderState>(
      () => CurrentResumeProvider(),
);

class CurrentResumeProvider extends Notifier<CurrentResumeProviderState> {
  @override
  CurrentResumeProviderState build() {
    return CurrentResumeProviderState.empty();
  }

  void saveProfile({
    String? id,
    String? address,
    String? email,
    String? phone,
    String? name,
    String? jobTitle,
    String? linkedin,
    String? github,
    String? website,
  }) {
    final existingId = state.profile.isNotEmpty ? state.profile.first.id : Uuid().v4();
    final newProfile = Profile(
      id: id ?? existingId,
      name: name,
      email: email,
      address: address,
      phone: phone,
      jobTitle: jobTitle,
      linkedin: linkedin,
      github: github,
      website: website,
    );
    state = state.copyWith(profile: [newProfile]);
  }

  void saveSummary({String? id, String? summaryText}) {
    final existingId = state.summary.isNotEmpty ? state.summary.first.id : Uuid().v4();
    final newSummary = Summary(
      id: id ?? existingId,
      summary: summaryText,
    );
    state = state.copyWith(summary: [newSummary]);
  }


  void saveExperience({
    String? id,
    String? jobTitle,
    String? companyName,
    String? startDate,
    String? endDate,
    String? description,
  }) {
    final item = Experience(
      id: id ?? const Uuid().v4(),
      jobTitle: jobTitle,
      companyName: companyName,
      startDate: startDate,
      endDate: endDate,
      description: description,
    );

    if (id == null) {
      state = state.copyWith(experience: [...state.experience, item]);
    } else {
      final index = state.experience.indexWhere((e) => e.id == id);
      if (index != -1) {
        final updatedList = List<Experience>.from(state.experience);
        updatedList[index] = item;
        state = state.copyWith(experience: updatedList);
      }
    }
  }

  void saveEducation({
    String? id,
    String? degree,
    String? institution,
    String? grade,
    String? startDate,
    String? endDate,
    String? description,
  }) {
    final item = Education(
      id: id ?? const Uuid().v4(),
      degree: degree,
      institution: institution,
      grade: grade,
      startDate: startDate,
      endDate: endDate,
      description: description,
    );

    if (id == null) {
      state = state.copyWith(education: [...state.education, item]);
    } else {
      final index = state.education.indexWhere((e) => e.id == id);
      if (index != -1) {
        final updatedList = List<Education>.from(state.education);
        updatedList[index] = item;
        state = state.copyWith(education: updatedList);
      }
    }
  }

  void saveProject({
    String? id,
    String? title,
    String? link,
    String? startDate,
    String? endDate,
    String? description,
  }) {
    final item = Project(
      id: id ?? const Uuid().v4(),
      title: title,
      link: link,
      startDate: startDate,
      endDate: endDate,
      description: description,
    );

    if (id == null) {
      state = state.copyWith(projects: [...state.projects, item]);
    } else {
      final index = state.projects.indexWhere((e) => e.id == id);
      if (index != -1) {
        final updatedList = List<Project>.from(state.projects);
        updatedList[index] = item;
        state = state.copyWith(projects: updatedList);
      }
    }
  }

  void saveCertification({
    String? id,
    String? title,
    String? issuingOrganisation,
    String? date,
    String? description,
  }) {
    final item = Certification(
      id: id ?? const Uuid().v4(),
      title: title,
      issuingOrganisation: issuingOrganisation,
      date: date,
      description: description,
    );

    if (id == null) {
      state = state.copyWith(certifications: [...state.certifications, item]);
    } else {
      final index = state.certifications.indexWhere((e) => e.id == id);
      if (index != -1) {
        final updatedList = List<Certification>.from(state.certifications);
        updatedList[index] = item;
        state = state.copyWith(certifications: updatedList);
      }
    }
  }

  void saveSkill({String? id, String? skillName}) {
    final item = Skills(
      id: id ?? const Uuid().v4(),
      skill: skillName,
    );

    if (id == null) {
      state = state.copyWith(skills: [...state.skills, item]);
    } else {
      final index = state.skills.indexWhere((e) => e.id == id);
      if (index != -1) {
        final updatedList = List<Skills>.from(state.skills);
        updatedList[index] = item;
        state = state.copyWith(skills: updatedList);
      }
    }
  }

  void saveLanguage({String? id, String? languageName}) {
    final item = Language(
      id: id ?? const Uuid().v4(),
      language: languageName,
    );

    if (id == null) {
      state = state.copyWith(language: [...state.language, item]);
    } else {
      final index = state.language.indexWhere((e) => e.id == id);
      if (index != -1) {
        final updatedList = List<Language>.from(state.language);
        updatedList[index] = item;
        state = state.copyWith(language: updatedList);
      }
    }
  }


  void deleteExperience(String id) {
    state = state.copyWith(
      experience: state.experience.where((e) => e.id != id).toList(),
    );
  }

  void deleteEducation(String id) {
    state = state.copyWith(
      education: state.education.where((e) => e.id != id).toList(),
    );
  }

  void deleteProject(String id) {
    state = state.copyWith(
      projects: state.projects.where((e) => e.id != id).toList(),
    );
  }

  void deleteCertification(String id) {
    state = state.copyWith(
      certifications: state.certifications.where((e) => e.id != id).toList(),
    );
  }

  void deleteSkill(String id) {
    state = state.copyWith(
      skills: state.skills.where((e) => e.id != id).toList(),
    );
  }

  void clearResume() {
    state = CurrentResumeProviderState.empty();
  }

  void loadResume(CurrentResumeProviderState savedState) {
    state = savedState;
  }

  void deleteLanguage(String id) {
    state = state.copyWith(
      language: state.language.where((e) => e.id != id).toList(),
    );
  }
}

class CurrentResumeProviderState {
  final List<Profile> profile;
  final List<Summary> summary;
  final List<Skills> skills;
  final List<Experience> experience;
  final List<Project> projects;
  final List<Education> education;
  final List<Certification> certifications;
  final List<Language> language;

  CurrentResumeProviderState({
    required this.profile,
    required this.summary,
    required this.skills,
    required this.experience,
    required this.projects,
    required this.education,
    required this.certifications,
    required this.language,
  });

  factory CurrentResumeProviderState.empty() {
    return CurrentResumeProviderState(
      profile: [],
      summary: [],
      skills: [],
      experience: [],
      projects: [],
      education: [],
      certifications: [],
      language: [],
    );
  }

  CurrentResumeProviderState copyWith({
    List<Profile>? profile,
    List<Summary>? summary,
    List<Skills>? skills,
    List<Experience>? experience,
    List<Project>? projects,
    List<Education>? education,
    List<Certification>? certifications,
    List<Language>? language,
  }) {
    return CurrentResumeProviderState(
      profile: profile ?? this.profile,
      summary: summary ?? this.summary,
      skills: skills ?? this.skills,
      experience: experience ?? this.experience,
      projects: projects ?? this.projects,
      education: education ?? this.education,
      certifications: certifications ?? this.certifications,
      language: language ?? this.language,
    );
  }
}