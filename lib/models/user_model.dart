import 'dart:convert';

class User {
  String id;
  String role;
  String firstName;
  String lastName;
  String email;
  String user;
  String password;
  String status;
  String registrationDate;

  // Enum-like values for state
  static const String ACTIVE = 'ACTIVE';
  static const String BLOCKING = 'BLOCKING';
  static const String INACTIVE = 'INACTIVE';

  User({
    required this.id,
    required this.role,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.user,
    required this.password,
    required this.status,
    required this.registrationDate,
  });

  // Convert User to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'role': role,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'user': user,
      'password': password,
      'status': status,
      'registrationDate': registrationDate,
    };
  }

  // Convert Map to User
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      role: map['role'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'] ?? '',
      user: map['user'] ?? '',
      password: map['password'] ?? '',
      status: map['status'] ?? '',
      registrationDate: map['registrationDate'] ?? '',
    );
  }

  // Convert User to JSON
  String toJson() => json.encode(toMap());

  // Convert JSON to User
  factory User.fromJson(String source) => User.fromMap(json.decode(source));
}
