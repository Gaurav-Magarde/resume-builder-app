
class Education {
  final String id;

  final String? degree;
  final String? institution;
  final String? grade;
  final String? startDate;
  final String? endDate;
  final String? description;
  Education({
    this.startDate,
    this.description,
    this.degree,
    this.institution,
    this.grade,
    this.endDate,
    required this.id,
  });
}
