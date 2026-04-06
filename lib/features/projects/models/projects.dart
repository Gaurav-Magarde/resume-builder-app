
class Project {
  final String id;

  final String? title;
  final String? link;
  final String? startDate;
  final String? endDate;
  final String? description;
  Project({
    this.startDate,
    this.description,
    this.endDate,
    this.title,
    this.link,
    required this.id,
  });
}
