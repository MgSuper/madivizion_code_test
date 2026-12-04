class Member {
  const Member({
    required this.id,
    required this.phone,
    required this.firstName,
    this.lastName,
    required this.dateOfBirth,
    required this.points,
    required this.tier,
  });

  final int id;
  final String phone;
  final String firstName;
  final String? lastName;
  final DateTime dateOfBirth;
  final int points;
  final String tier;

  String get fullName => [
    firstName,
    if (lastName != null && lastName!.isNotEmpty) lastName!,
  ].join(' ');
}
