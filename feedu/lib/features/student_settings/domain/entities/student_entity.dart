class StudentEntity {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String? github;
  final String bootcampName;
  final DateTime createdAt;

  StudentEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.github,
    required this.bootcampName,
    required this.createdAt,
  });

  String get fullName => '$firstName $lastName';

  String get initials {
    final f = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final l = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
    return '$f$l';
  }

  String get roleAndBootcamp => 'Student - $bootcampName';

  String get memberSinceFormatted {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[createdAt.month - 1]} ${createdAt.day}, ${createdAt.year}';
  }
}
