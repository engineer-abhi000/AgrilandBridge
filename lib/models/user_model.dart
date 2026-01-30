class User {
  final String email;
  final String? name;
  final String? contactNumber;
  final String? address;
  final String userType;

  User({
    required this.email,
    this.name,
    this.contactNumber,
    this.address,
    required this.userType,
  });
}