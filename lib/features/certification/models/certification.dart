
class Certification {
  final String id;
  final String? title;
  final String? issuingOrganisation;
  final String? date;
  final String? description;
  Certification({
    this.title,
    this.issuingOrganisation,
    this.date,
    this.description,
    required this.id,
  });
}

