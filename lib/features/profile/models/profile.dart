
class Profile {
  final String id;

  final String? address;
  final String? email;
  final String? phone;
  final String? name;
  final String? jobTitle;
  final String? linkedin;
  final String? github;
  final String? website;

  Profile({
    this.address,
    this.email,
    this.phone,
    this.name,
    this.jobTitle,
    this.linkedin,
    this.github,
    this.website,
    required this.id,
  });
}
